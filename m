From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mavericks cannot bootstrap due to missing curl dependencies
Date: Tue, 06 Jan 2015 15:37:14 +0000
Message-ID: <5606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5606
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using a virgin Mavericks machine, `nix-env -i curl` fails to configure with the following error:

```
checking run-time libs availability... failed
configure: error: one or more libs available at link-time are not available run-time. Libs used at link-time: -lssh2 -lssh2 -lssl -lcrypto -lldap -lz
builder for ‘/nix/store/cy8ybjfj0xd8jbpcj9yqi3lk4knvywzk-curl-7.39.0.drv’ failed with exit code 1
```

The workaround to get things started is to change `all-packages.nix`:

``` patch
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -940,7 +940,7 @@ let

   curl = callPackage ../tools/networking/curl rec {
     fetchurl = fetchurlBoot;
-    zlibSupport = true;
+    zlibSupport = false;
     sslSupport = zlibSupport;
     scpSupport = zlibSupport && !stdenv.isSunOS && !stdenv.isCygwin;
   };
```

Once all of the necessary libraries are built by Nix this isn't needed anymore, so I think the right solution is simply to increase the dependency set for `curl` when `zlibSupport` is `true`.

Pinging @edolstra @lovek323

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5606
