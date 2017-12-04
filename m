From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/networking: support static resolv.conf
Date: Mon, 04 Dec 2017 13:48:54 +0000
Message-ID: <32308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32308
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is necessary to support such use as:
```nix
{
  config = {
    environment.etc = {
      "resolv.conf".text = "nameserver 127.0.0.1\n";
    };
}
```
When `/nix/store` is read-only this already works except that `resolvconf` warns that it can not update `/etc/resolv.conf`; when `/nix/store` is writable, without this change `resolvconf` corrupts the store.

When `config.services.resolved.enable = true`, `config.environment.etc."resolv.conf"` is defined, so keeping the old conditional is redundant: https://github.com/NixOS/nixpkgs/blob/f2b690ae2b06f084ffc7fe62d89fbef4ba248879/nixos/modules/config/networking.nix#L250-L253

###### Things done

I have tested this PR with all combination of settings: `services.resolved.enable = true | false`, `environment.etc = { "resolv.conf" = } | { }`, `services.dnsmasq.enable = true | false`. It does not break anything and works as intended.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32308
base-commit: bd6ba753d312cd601c8aa1c6e78a5b6bdde9a4db
