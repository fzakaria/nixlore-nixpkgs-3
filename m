From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nginx: add EECDH+AESGCM and EDH+AESGCM SSL ciphers
Date: Mon, 24 Feb 2020 12:22:49 +0000
Message-ID: <80952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80952
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

In short: Some browsers / apps weren't able to connect to my web sites/services because of cipher mismatch.

I have some web pages and services running behind nginx. I use SSL with:
```
        forceSSL = true;
        enableACME = true;
```
SSL works for most browsers I've used, but one browser on my Android device and some TinyTinyRSS clients on my Android device refuse to connect because of `ERR_SSL_VERSION_OR_CIPHER_MISMATCH`.

I got some help from `dminuoso` in IRC. He pointed this website: https://syslink.pl/cipherlist/

Based on that, I added this to my configuration:
```
config.services.nginx.sslCiphers = "EECDH+AESGCM:EDH+AESGCM:" + options.services.nginx.sslCiphers.default
```
After that change, all the browsers and RSS clients managed to connect. So, I decided to make a pull request that modifies the default value.

**Disclaimer: I'm not at all familiar with SSL cipher stuff. Someone should review if this change affects security badly.**

Do you think this makes sense?

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/80952
base-commit: 8cf6d496bc5d17d175a69b71df34debd0d68d935
