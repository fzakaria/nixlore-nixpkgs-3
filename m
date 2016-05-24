From: "womfoo" <womfoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mod_auth_mellon: init at 0.12.0 and dependency lasso: init at 2.5.1
Date: Tue, 24 May 2016 18:57:53 +0000
Message-ID: <15677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15677
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been using this branch internally for some time with this apache module working fine. I just need help getting rid of the LD_LIBRARY_PATH hack inside the systemd service.

Without this, the apache spits out:

```
(process:5891): Lasso-CRITICAL **: 2016-05-25 02:24:05 (lasso.c/:182) Unable to load default xmlsec-crypto library. Make surethat you have it installed and check shared libraries path(LD_LIBRARY_PATH) environment variable.
[Wed May 25 02:31:22.268509 2016] [auth_digest:notice] [pid 9751] AH01757: generating secret for digest authentication ...
[Wed May 25 02:31:22.270075 2016] [mpm_prefork:notice] [pid 9751] AH00163: Apache/2.4.18 (Unix) configured -- resuming normal operations
[Wed May 25 02:31:22.270094 2016] [core:notice] [pid 9751] AH00094: Command line: 'httpd -f /nix/store/fn7p4icpr9aqf4hhzqwg9rhxgny7gpw1-httpd.conf'
[Wed May 25 02:31:33.133642 2016] [:error] [pid 9752] [client ::1:34196] Error initializing lasso server object. Please verify the following configuration directives: MellonSPMetadataFile and MellonSPPrivateKeyFile., referer: http://localhost/
[Wed May 25 02:31:33.134854 2016] [:error] [pid 9752] [client ::1:34196] Error initializing lasso server object. Please verify the following configuration directives: MellonSPMetadataFile and MellonSPPrivateKeyFile., referer: http://localhost/
```

ldd shows xmlsec libs but I'm not sure why its still fails.

```
$ ldd /nix/store/nky7w3k2qc7y7kpc7sq3hh3l3s4l7zvh-mod_auth_mellon-0.12.0/modules/mod_auth_mellon.so | grep xml
    libxmlsec1-openssl.so.1 => /nix/store/7zx4sxcwkhnfqabgc6v1qs99m080lgpi-xmlsec-1.2.20/lib/libxmlsec1-openssl.so.1 (0x00007efe23e96000)
    libxmlsec1.so.1 => /nix/store/7zx4sxcwkhnfqabgc6v1qs99m080lgpi-xmlsec-1.2.20/lib/libxmlsec1.so.1 (0x00007efe23c2f000)
    libxml2.so.2 => /nix/store/zpv590jwvr272qlh9iqyr41f6izd0x9z-libxml2-2.9.3/lib/libxml2.so.2 (0x00007efe22dc3000)
```

Anyone experienced this issue before?

If you want to help out testing this, here is a [gist](https://gist.github.com/womfoo/f8a4413cfe57c8de7e6220ad82aadb0f) with a sample config.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15677
base-commit: 382969b3f8faba8fffab8591585b1d1e368a7bd9
