From: "mstone" <mstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] darwin: WWWCurl: fix CURL_DID_MEMORY_FUNC_TYPEDEFS build error
Date: Fri, 05 Aug 2016 22:53:35 +0000
Message-ID: <17548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17548
X-GitHub-Login: mstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Building nixUnstable on Darwin currently fails with error:

```
./curlopt-constants.c:19:58: error: non-void function 'constant' should return a value [-Wreturn-type]
            if (strEQ(name, "DID_MEMORY_FUNC_TYPEDEFS")) return CURL_DID_MEMORY_FUNC_TYPEDEFS;
```

which can be worked around as described in https://github.com/szbalint/WWW--Curl/issues/16#issuecomment-222556096
###### Things done
- [ ] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [x] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Apply the patch from

  https://github.com/szbalint/WWW--Curl/issues/16#issuecomment-222556096

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17548
base-commit: dece583a94e8018c55f3a82824dc1b904b4a535a
