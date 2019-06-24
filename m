From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] TSM client
Date: Mon, 24 Jun 2019 19:28:11 +0000
Message-ID: <61312.c505146835@nixpkgs.nixlore.dev>
In-Reply-To: <61312@nixpkgs.nixlore.dev>
References: <61312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61312#issuecomment-505146835
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your response that helped me understand your objections more clearly.  I updated the request in order to tweak some minor details (explained below).  However, irrespective of other packaging details, I am still confused by the interplay of symlinks and purity:

> My argument goes against what I wrote just above.  File-based references, i.e., softlinks and hardlinks.

>> `vim`, `bash`, `tmux`, `ssh{,d}`, `git`, and many more consult configuration files in `/etc` when invoked.

> These are not references of the same kind.  The main difference between the two is in expectations.  Resolving a configuration file from inside a running program is in the responsibility of the program itself.  Providing a filesystem without broken links is not.

This leaves me with the impression that it is considered alright when a program looks into `/etc` to find configuration as long as there is no symlink (or hardlink) involved.  However, this one contests the impression:

> A package should not reference anything outside the known scope of the nix package manager with very few exceptions, e.g., runtime data (usually databases of any kind).  And even that is a concession to practicality.  I give you the very idea of NixOS:
>
> 1. The system is (ideally) stateless.
> 2. Consequently, a `/nix/store` path to a system configuration uniquely identifies the complete closure of the system, its applications, their configuration.
> 3. Consequently, calling an application from the closure of a particular system configuration always yields the same result (when executed on the same machine).
> 4. This even holds when a different system configuration was active in the meantime.
>
> [...]
>
> I hope, I could prove to you, that your conclusions are wrong, here. Sidestepping /etc is exactly what makes tsm-client in incarnation X differ from its incarnation Y.  X references the configuration from X, and Y from Y.  In your case, both would refer to the configuration of whatever system configuration is active at the time, e.g., Z.  This brakes the consistency guarantees you may expect (and we strive to provide) from a NixOS system configuration.

These definitions are independent of the usage of symlinks/hardlinks.  In particular, by this definition, the programs listed above (and many more) suffer impurity.  E.g. the command `ssh hostname` still depends on whatever the administrator has written in  `/etc/ssh/ssh_config`.  By that standard, even Nix itself is impure as it consults `/etc/nix/nix.conf`.

I still can't grasp why dependence on outside state is acceptable unless a symlink is involved.  While a filesystem with a "broken symlink" (as criticised above) isn't nice, it won't do any additional harm when compared to a missing config file that is referenced without passing through a symlink. For instance:

* `sshd` works alright if a proper configuration file is placed in `/etc/ssh/sshd_config` as documented by the man page.  If it is missing, `sshd` says so and fails.
* `dsmc` on classical Linux distributions works alright if a proper configuration file is placed in TSM's directory structure as ordered by the documentation.  If it is missing, `dsmc` says so and fails.
* `dsmc` as declared in this pull request works alright if a proper configuration file is placed in `/etc/tsm-client/` as denoted in the package's description.  If it is missing, `dsmc` says so and fails.

All those behaviours are certainly impure to the degree that local configuration is not included in the package itself.  Yet, it matches most users' expectations, and it works flawlessly on NixOS and on non-NixOS systems.  *How* the config file is discovered in the end is an implementation detail that is of no interest to the admin as long as *where* the file is to be placed is documented.

To aid the admin, I added a hint about the configuration file's placement in the `longDescription` of the package.  Also, I expanded the module to create the API's configuration file as well.

> We avoid statefulness in /etc (configuration files in general) as much as possible by:
>
> - Directly referencing the constructed configuration file in the /nix/store via command-line switches etc.,
> - Wrapping binaries, so that they point to the right incarnation of the configuration file or, at least, by
> - Making /etc/<configfile> a symlink to a /nix/store path.
>
> We even support copying the file from the /nix/store to /etc and setting its owner/mode bits on each start if an application really does not accept a symlink (for god's sakes!).  Look at the openafs module for an instance of this.  Also look at the cups module for the fireworks we burn to provide a writable state directory, yet a stateless configuration, all in the same directory.  And if that still is not enough to please your application, you can use an activation script to execute code on every boot or system configuration change to do something useful.
>
> So... stepping back, looking at the infrastructure NixOS actually provides you with to avoid statefulness.  No, breaking this rule lightly and uncalled for is not acceptable.

This leaves me confused.  This pull request uses the method advertised in the third bullet point of yours to spare the admin the hassle of having to prepare the config file by hand.  So, if you want to ensure that TSM's config file is in the Nix store, this pull request satisfies your needs.  By using the NixOS module in this pull request, you will have a config file that is generated in the store and then referenced by a symlink in `/etc`.  Note that only on non-NixOS systems, where the NixOS module is not applicable, the actual place of the configuration file is in `/etc`; but even there the administrator may still decide to symlink back into the Nix store from `/etc`.

> I can only refer you to IRC or the discourse forum for further guidance.  But anyway, could you please concisely list which of your use cases it would hinder to not set up the symlink but to follow the approach I showed you?  I think, I haven't understood your problem domain, yet.

As I'm still not sure how to balance practicability and purity here, I will consult Discourse.

Regarding the use cases I'd like to cover, they represent most combinations of

1. (a) NixOS and (b) Nix on non-NixOS
2. (a) command line client and (b) linking aginst the API
3. (a) called by root or systemd and (b) called by non-root user

in addition to

4. the config file contains several server stanzas
5. the config file sees regular changes

The combination 2b+3a is of no real interest to me, the combination 2a+3b is used occasionally only.  All other combinations are very important.

Talking about expectations, non-NixOS systems are a concern for me in particular, as admins are used to just modifying the config file and expecting the change to be active immediately (like adding a certificate to `ssh_known_hosts` is for `ssh`).  It would likely be a source of constant mishaps if the admin and/or users would have to remember to rebuild wrapper packages whenever the config changes.  Moreover, it would deprive users of the possibility to simply use `nix-env` to install a usable `tsm-client` (again, as is normal with `ssh` and most other tools, including also Apache's `httpd`, as discussed earlier).

> But it is the very responsibility of a package maintainer to correctly instate the configuration of a package that depends on another one.
> [...]
> You could write a package setup hook in tsm-client that does all the magic to the application binaries whenever you add tsm-client to the descendant's buildInputs.

`dsm.sys` is a file the administrator of a system has to provide, not the package maintainer.  The package maintainer can only design the package such that providing a config file is as easy as possible for the administrator.  So while using a setup hook to supply descendent packages with `DSMI_DIR`-creating wrappers is a beautiful concept, we would ultimately wind up again with the question of the source/placement of the configuration file: Either baked into a wrapper package in the store, or discovered in a documented place outside of the store via a symlink.

>> Why would I add procps to runtimeDependencies? TSM doesn't link against procps (not sure if that would be possible at all), but TSM actually calls the executable ps, so ps must be in the PATH.

> Because it adds procps to the runtime closure of tsm-client.  So, whenever somebody installs tsm-client, procps also get's installed. Thus, procps is always in PATH for tsm-client.

When trying what you suggested, `dsmc` responded `sh: ps: command not found`.  And this is consistent with the nixpkgs manual: `runtimeDependencies` are added to the RPATH of executables.  This is completely unrelated to the `PATH` environment variable.  So I will stick to adding `procps` to the `PATH` with `makeWrapper` (together with the optional packages `jdk8` and `acl`).

Yet I want to thank you for reminding me of the `runtimeDependencies` argument.  As mentioned earlier in this discussion thread, TSM requires "libdevmapper.so v1.01 or higher" for "image backup and restore functions for LVM2 volumes".  autoPatchElf doesn't detect any dependency on libdevmapper.so by itself, so adding `lvm2` (which contains libdevmapper) to `buildInputs` wouldn't make a difference.  I suspect TSM accesses libdevmapper only when needed, then likely through dlopen and dlsym.  Like adding `acl` to the `PATH` to enable ACL functions, adding `lvm2` to `runtimeDependencies` should therefore enable LVM2 volume functions.  I updated the pull request to do so (and added `null` as default for optional packages), although I can't test it.  As with `acl`, I expect the increase in closure size to be too small to warrant a separate `tsm-client-with-lvm` package.

> I am not, but I think, it would cover my use cases.
> I am always willing to share my insights.

Thanks for you offer, and moreover thanks for the assessment of your use cases.  This feeds me with optimism regarding this pull request.
