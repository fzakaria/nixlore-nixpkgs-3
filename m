From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] services.tinydns: Extend module with typed DNS records
Date: Wed, 21 Nov 2018 20:45:25 +0000
Message-ID: <50891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50891
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 Improvements:
 - tinydns user with fixed UID
 - service is no longer stopped on configuration change but just its database is
   reloaded
 - Replace the untyped verbatim data option with a structured records option
 - Payloads for special DNS records, like URI or SRV, are properly encoded as
   256-byte short strings.
 - Timestamps can be supplied as seconds since Epoch and are converted to TAI64

###### Motivation for this change
More complicated record types, like URI or SRV records, need to be supplied as encoded strings to tinydns-data. This is hard to maintain, as it requires knowledge of the payload format as well as encoding integers in `\000` octal notation. Additionally, timestamps are kept in TAI64 format and there is very little tooling available to tranform dates into TAI64 timestamps. The module is extended by a `records` option that provides types of DNS records which take various numbers of arguments and convert them into tinydns-data records.

###### Option format
The format of the DNS records is unusual as some have to be provided as functions, like this:
```
services.tinydns.records = [
  { data = ".example.com:1.2.3.4:a"; }
  { SRV = f: f "_some.service.example.com" 1 1 123 "server.example.com."; }
];
```
as opposed to a more conventional format like:
```
service.tinydns.records = [
  { type = "SRV"; service = "_some.service.example.com"; priority = 1; weight = 1;
    port = 123; target = "server.example.com."; }
];
```
The reason is simple: Even a medium site needs hundreds of records, which makes the first format, although harder to write at first, much easier to maintain and read in long lists of records.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/50891
base-commit: 5d4d7c24c72c53eb6a112027f5b32ba61e0939dc
