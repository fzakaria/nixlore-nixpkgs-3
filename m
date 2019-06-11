From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] TSM client
Date: Tue, 11 Jun 2019 17:15:37 +0000
Message-ID: <61312.c500939316@nixpkgs.nixlore.dev>
In-Reply-To: <61312@nixpkgs.nixlore.dev>
References: <61312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61312#issuecomment-500939316
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your suggestions, @spacefrogg. It is really good to see that I will not be the sole user of that package! I applied most of your requested changes.

Considering your suggestion to create a wrapper script in a NixOS module, I beg to differ. Since creating that wrapper concerns several of your per-line requests, I will concentrate my response to that concept here.

I am convinced that the symlink to `dsm.sys` in `/etc` *from within the package* is a better approach than reassembling the `DSM_DIR` (and adding `dsm.sys`) *outside of* the core package, for the following reasons:

* It is certainly right that a reference to `/etc` constitutes a dependency on state outside of the package. However, this is standard practice in most packages containing system software in nixpkgs. For instance, most server software that handles logins reference `/etc/pam.d` somewhere inside their binaries to find out how to authenticate users and alike. While such software references `/etc` via a hardcoded path inside some binary in most cases (or is patched to do so, e.g. `fuse`), using a symlink is no different. In particular, a symlink causes no further problems.
* According to IBM's documentation (https://www.ibm.com/support/knowledgecenter/en/SSEQVQ_8.1.7/client/c_cfg_spevunix.html), the directory pointed to by `DSM_DIR` must contain most of the executables, `dsm.sys`, and "resource files". Those, in turn, encompass the language directories (`EN_US` and similar), but probably more. All of those files are simply static data, with `dsm.sys` being the lone exception. Therefore, it's no problem to let the environment variable point to the directory inside the package. In contrast, reassembling the `DSM_DIR` outside of the package is complicated, occupies additional space, and is prone to missing files. For instance, the example wrapper for the NixOS module is only symlinking `EN_US` thereby losing support for other languages.
* Removing the wrappers from the `tsm-client` package would render that package useless without the NixOS module, e.g., if used on other distributions where Nix is installed, but NixOS modules can't be used. Users would likely have to write a similar wrapper by hand.
* I expect this to be even more of a problem for API users, as software linking against the `tsm-client` certainly brings no script for rebuilding the `DSMI_DIR`, leaving that task again for the user.
* Adding other packages to the `PATH` via a wrapper in the derivation is a common method in nixpkgs -- grepping in nixpkgs for `makeWrapper` yields many examples for this, `git` and `vim` amongst them. Removing the wrapper from the `tsm-client` package cuts the dependency on `procps` and `jdk` for non-NixOS users. The unwrapped binaries actually do depend on outside state as they will invoke whatever happens to be in `PATH`. I can't imagine a use case where it is necessary to call the command line utilities without `procps` or (optionally) `java` in the `PATH`.
* Adding `DSM_CONFIG` and `DSM_LOG` to the wrapper does make it behave the same whether called by systemd or by hand, but there is no need for that. In fact, the environment variables are used to modify the behaviour of `dsmc`. If the user wants to connect to a different server, s/he will likely provide her/his own `dsm.opt` file.
* In contrast, providing config files to systemd services by adding environment variables like `DSM_CONFIG` is a standard method. Most software uses command line options for this (like `sshd -C /path/to/config-file`) but it is the same principle. (Note that I replaced the environment variable with the `-se` command line option now.)

On a sidenote: I used to have a similar setup on my machines -- I reassembled the `DSM_DIR` (the directory where my package's symlink `dsm_dir` points to) in `/etc/tsm-client` and -- from time to time -- had to adjust my copy of the directory as it turned out I missed some important files in the package's directory. I think that now I understand much better how IBM wants that directory to be used. Based on my understanding, the symlink to `/etc` appears to me to be a solution that is much more robust and less complicated than reassembling the `DSM_DIR` directory by script or wrapper.
