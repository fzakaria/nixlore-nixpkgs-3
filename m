From: "Oro" <Oro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/mindustry: init
Date: Mon, 20 Apr 2020 20:25:06 +0000
Message-ID: <85634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85634
X-GitHub-Login: Oro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
To host a Mindustry server on NixOS via services configuration.
Note that mindustry can open up a socket connection when setup via e.g.
```nix
      services.mindustry = {
        enable = true;
        extraConfig.socketInput = true;
      };
```
This can then be used to send commands to the server (it only listens on localhost) with e.g. nc
```bash
echo "shuffle" | nc -w1 127.0.0.1 6859
```
I am not 100% happy with that, if anyone has gotten some ideas I'd be glad to hear them.

Also, I am not sure how I would be able to implement a graceful shutdown of mindustry-server, again feedback welcome.

CC: @fgaz  maintainer of pkgs.mindustry

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85634
base-commit: d4c2f1ab5d1fe5f39d8334547bd7e5eb7e68e568
