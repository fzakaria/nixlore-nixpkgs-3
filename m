From: "kraem" <kraem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/unbound: add enableRemoteAccess option
Date: Sat, 08 Feb 2020 19:49:07 +0000
Message-ID: <79559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79559
X-GitHub-Login: kraem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`unbound-control` which is installed with package `unbound` when activating the module wasn't able to access the server because it was looking for the config file in /etc so I thought I'd make options to enable this more easily.

###### Things done

* Implemented an option `enableRemoteAccess`, an option that sets remote-control setting to true in unbound.conf
* The option also generates key + certificate and listens to `127.0.0.1` and `::1` by default. The interface + port can be altered with the other options `remoteAccessInterfaces` and `remoteAccessPort` for remote access.
* Wrapped `unbound-control` and `unbound-checkconf` so it points to the config file in `stateDir` instead of the packages default configuration dir in /etc
  * I don't know if that's what [these lines](https://github.com/NixOS/nixpkgs/blob/c704c07ff17d95a358e315c2ffd5ad2732f47b47/pkgs/tools/networking/unbound/default.nix#L52-L54) are supposed to do. Somehow `unbound-anchor` say the default dir for root key fil is under /nix/store

###### Thoughts

I added the wrapping to systemPackages because I added `unbound-checkconf` to the wrapping.
I could change [this](https://github.com/NixOS/nixpkgs/compare/master...kraem:nixos/unbound?expand=1#diff-af0e676aa026493eac8384bd688abbdfR164) to
```
    environment.systemPackages = [ cfg.package ] 
      ++ optionals cfg.enableRemoteAccess [ (hiPrio unboundWrapped) ];
```
if that's better.

**I am happy for pointers and tips** of course :)

###### Checkboxes
- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/79559
base-commit: f7ac956a2b5b8c7f3a50c63547af493c68372169
