From: "elasticdog" <elasticdog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.pywinrm: old rev -> 0.1.1
Date: Sun, 29 May 2016 18:40:15 +0000
Message-ID: <15813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15813
X-GitHub-Login: elasticdog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This was previously tied to an older commit rev and not an actual release version; and that old commit was causing connectivity issues due to improper SSL support. That is fixed in the 0.1.1 release.
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [x] OS X
  - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Note that I did test with `nox-review wip`, but get the following error:

```
error: libgssapi_krb5.so: cannot open shared object file: No such file or directory
builder for ‘/nix/store/brsyi1qw9b1nrwsmfd4l7dridhnjr191-python3.5-pywinrm-0.1.1.drv’ failed with exit code 1
```

...but the [Kerberos support is optional](https://github.com/diyan/pywinrm/tree/v0.1.x#to-use-kerberos-authentication-you-need-these-optional-dependencies), and I wasn't sure how to have it completely ignored. Outside of nox-review, everything works as expected connecting to Windows hosts without Kerberos. Any suggestions on how that optional dep should be handled better?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15813
base-commit: bfefc54bc50af7fa59594b9690833a273cdc5542
