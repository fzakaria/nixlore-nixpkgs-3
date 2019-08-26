From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gnurl: 7.64.0 -> 7.65.0
Date: Mon, 26 Aug 2019 18:34:55 +0000
Message-ID: <67520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67520
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
fixing @r-ryantm failed updates

insight into disabling a bunch of protocols located here: https://gnunet.org/en/gnurl.html

bumped gnunet as well:
- no longer supports nss
- did a little expression clean-up

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @falsifian @vrthra

still features ssl, (just only gnutls, by design):
```
$ ./result/bin/gnurl --version
curl 7.65.3 (x86_64-pc-linux-gnu) libcurl/7.65.3 GnuTLS/3.6.9 zlib/1.2.11 libidn2/2.2.0
Release-Date: 2019-08-15
Protocols: http https
Features: AsynchDNS HTTPS-proxy IDN IPv6 Largefile libz NTLM SSL TLS-SRP UnixSockets
```
```
[4 built, 177 copied (713.0 MiB), 167.3 MiB DL]
https://github.com/NixOS/nixpkgs/pull/67520
2 package were build:
gnunet libgnurl
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67520
base-commit: bfcab9807440410715c0167b408b22faf39b8f9b
