From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Docker-containers: Consider the exit status of docker run in ExecStop
Date: Tue, 24 Dec 2019 20:14:04 +0000
Message-ID: <76444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76444
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

If the docker run command exits with a positive exit status we don't need to stop it.

In fact, if we try to stop it, the `docker stop` command will fail which then makes the service fail and that obviously shouldn't happen (see #73114).

I am aware that checking things with a shell script like that seems hacky but the systemd manual states that `ExecStop` needs to account for exit status by itself and there is no simpler way to make it do that afaik.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after) ~5K
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

I have no idea how I would go about using NixOS tests and a link to the source of a bunch of tests doesn't help. If someone could give me an example for this, that'd teach me a lot. (I did test it manually though.)
I tried the nixpkgs-review command but I don't think I used it properly, how do I do that? Is this even relevant for modules?

This is my first PR, I am pretty sure I missed something else too. Please tell me if I did and what.

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/76444
base-commit: a8fc904c7c0d66f07d22bcb59a46d2bd72f8ddae
