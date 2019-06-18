From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] TSM client
Date: Tue, 18 Jun 2019 17:38:07 +0000
Message-ID: <61312.c503237428@nixpkgs.nixlore.dev>
In-Reply-To: <61312@nixpkgs.nixlore.dev>
References: <61312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61312#issuecomment-503237428
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > No file-based references to outside a nixpkg.

> I'm not sure if your argument goes against a symlinks in particular or against any kind of reference that points outside of the Nix store.

My argument goes against what I wrote just above. File-based references, i.e., softlinks and hardlinks.

> * It is common for packages to reference files outside of `/nix/store`.  `vim`, `bash`, `tmux`, `ssh{,d}`, `git`, and many more consult configuration files in `/etc` when invoked.  Those references are no problem as their targets are properly documented or at least common knowledge.

These are not references of the same kind. The main difference between the two is in expectations. Resolving a configuration file from inside a running program is in the responsibility of the program itself. Providing a filesystem without broken links is not. You may not like this distinction, but I, myself, regard this as common consensus (by mere observation) among Linux distribution maintaining folks.

> * A symlink -- while being more prominent -- has the same effect as a simple file containing a reference.  Binaries can use and follow a symlink like they follow a path that is denoted elsewhere in the package.

Maybe, but this similarity is not relevant. See my previous remark.

> * Symlinks to targets beyond the Nix store are also common practice in nixpkgs, see e.g. `linux-pam`, `spacefm`, `roundcube`, `bluez`, `openfire`, and more.  Most of those point to out-of-package configuration files in `/etc`, thereby accomplishing exactly what I want to accomplish with `tsm-client`.  Hydra seems to have no problems with these packages as long as the license is acceptable.

True, and the term you are looking for is _purity_, _impure package_ and descendants. We try to keep packages pure as much and as often as possible. A package should not reference anything outside the known scope of the nix package manager with very few exceptions, e.g., runtime data (usually databases of any kind). And even that is a concession to practicality. I give you the very idea of NixOS:
1. The system is (ideally) stateless.
2. Consequently, a `/nix/store` path to a system configuration uniquely identifies the complete closure of the system, its applications, their configuration.
3. Consequently, calling an application from the closure of a particular system configuration always yields the same result (when executed on the same machine).
4. This even holds when a different system configuration was active in the meantime.

The consequence from 3. is, that applications cannot have state, which is impractical, which is why local application state is treated separately. But even then, look at the postgres NixOS module and you will find that it uses versioned directories for its application state. This way, you at least have the possibility to downgrade again, should the database upgrade mess up your end-user application. On a 'normal' Linux distribution you would have literally messed up when you upgraded without making backups first.

As a sidenote: With `pam` you have picked a special case of package impurity, that is really hard to solve due to its basic service it provides to a system. You need it everywhere under insanely varied circumstances. The others look like bad quality packages (without having looked into it). `roundcube` is definitely a case for bad quality software design, as it expects to be allowed to write into its own code base. This is the case for a lot of so-called "web applications".

> * Last but not least, I simply can't spot a problem with NixOS that the symlink would provoke, as long as it points to a sane and fixed location.  It is common and apparently legitimate for packages in nixpkgs to reference files with configuration, state or runtime data outside of the Nix store.

Okay, now to the _other_ side of the story... As mentioned, NixOS allows application state, although it strives for purity through statelessness. If it would have been practically achievable and sustainable (i.e., maintainable), there would be no `/etc` directory. You can see that we strive very hard to get rid of the statefulness of `/etc` by the way we literally generate a complete shadow tree and copy everything to the real directory on each system startup and each system configuration change. Allowing references to `/etc` is a concession to broken software (well, no longer valid design assumptions) and practicality. We avoid statefulness in `/etc` (configuration files in general) as much as possible by:
- Directly referencing the constructed configuration file in the `/nix/store` via command-line switches etc.,
- Wrapping binaries, so that they point to the right incarnation of the configuration file or, at least, by
- Making `/etc/<configfile>` a symlink to a `/nix/store` path.

We even support _copying_ the file from the `/nix/store` to `/etc` and setting its owner/mode bits on each start if an application _really_ does not accept a symlink (for god's sakes!). Look at the openafs module for an instance of this. Also look at the cups module for the fireworks we burn to provide a writable state directory, yet a stateless configuration, all in the _same_ directory. And if that _still_ is not enough to please your application, you can use an activation script to execute code on every boot or system configuration change to do something useful.

So... stepping back, looking at the infrastructure NixOS actually provides you with to avoid statefulness. No, breaking this rule lightly and uncalled for is not acceptable.

> Is there any documentation or otherwise documented consensus that explicitely forbids -- or frowns upon -- references pointing out of the Nix store? What is the rational to avoid such references in general? Although I still consider myself a novice w.r.t. Nix packaging, the ban on outside references stands in stark contrast to everything in nixpkgs I've seen so far. On the other hand, not using the symlink would hamstring many of my use cases. So please understand my skepticism and excuse my insistence.

I can only refer you to IRC or the discourse forum for further guidance. But anyway, could you please concisely list which of your use cases it would hinder to not set up the symlink but to follow the approach I showed you? I think, I haven't understood your problem domain, yet.

> The safety and comfort of a NixOS module is independent of the usage of `/etc`. This pull request uses a module to place the config file in `/etc` (similar to other software, e.g. `sshd`), providing the abstraction of the module. Using a wrapper and sidestepping `/etc` does not give any benefit over the symlink to a config file in `/etc` if that file is generated by the NixOS module. On non-NixOS systems -- and even on NixOS if root explicitely chooses to do so -- root may also provide a handmade config file. This would be a conscious decision by root, and I consider this possibility an improvement as it facilitates usage of `tsm-client` on non-NixOS systems. Of course, root has to ensure that the file is correct, but this is no different from other software using config files in `/etc` (irrespective of the distribution).

I hope, I could prove to you, that your conclusions are wrong, here. Sidestepping `/etc` is exactly what makes `tsm-client` in incarnation X differ from its incarnation Y. X references the configuration from X, and Y from Y. In your case, both would refer to the configuration of whatever system configuration is active at the time, e.g., Z. This brakes the consistency guarantees you may expect (and we strive to provide) from a NixOS system configuration.

> The software would need it as TSM's API needs the `DSMI_DIR` environment variable containing a properly prepared `dsm.sys` (like the command-line client that needs a `DSM_DIR`). A package maintainer, not knowing the content of `dsm.sys` in advance, would face the same dilemma and would likely end up with the same symlink solution that I prefer, since this solution doesn't require the package to be rebuild whenever the configuration file `dsm.sys` needs modification (assuming that the maintainer uses another Nix recipe to prepare the package linking against `tsm-client`).

But it is the very responsibility of a package maintainer to correctly instate the configuration of a package that depends on another one. If we could automate that task, we would do so. If it is as easy as providing every descendent with the right DSMI_DIR environment variable, it's even a no-brainer (maybe not trivial to write, just the architectural idea is). You could write a package setup hook in `tsm-client` that does all the magic to the application binaries whenever you add `tsm-client` to the descendant's `buildInputs`. That is exactly what happens when using cmake or autobuild or... In this sense, linking to `/etc` from inside the `/nix/store` breaks a second rule. A nix package should be described declaratively. You describe the result you want to achieve and let nix care for how to get there. You reference content, not locations. The locations that provide you with the content are resolved by nix.

> Why would I add `procps` to `runtimeDependencies`? TSM doesn't link against `procps` (not sure if that would be possible at all), but TSM actually calls the executable `ps`, so `ps` must be in the `PATH`. The wrappers in this pull request accomplish exactly that.

Because it adds `procps` to the runtime closure of `tsm-client`. So, whenever somebody installs `tsm-client`, `procps` also get's installed. Thus, `procps` is always in PATH for `tsm-client`. And yes, the wrappers do that. It is an optimization to avoid double-wrapping but not a necessary thing to do. Actually, calling `tsm-client` is in no way performance critical (in the sense of "is usually called 1000 times per second"). Just go ahead, leave your wrappers (except DSM_DIR) and wrap again in the nixos module.

> I'm still convinced that the symlink to `/etc` is a dependable solution, nevertheless (or maybe for exactly that reason), I'd like to know if the pull request in its current version could also cover your use cases.

I am not, but I think, it would cover my use cases.

I am always willing to share my insights.
