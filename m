From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Upgrade OpenSSL for CVE-2017-3732, CVE-2017-3193
Date: Thu, 02 Nov 2017 18:57:08 +0000
Message-ID: <31144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31144
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

OpenSSL 1.1.0g and 1.0.2m were released. The following patch gets us half of the way there:

```diff
diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 5a4d23b6a39..68e88cc57d0 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -107,13 +107,13 @@ let
 in {
 
   openssl_1_0_2 = common {
-    version = "1.0.2l";
-    sha256 = "037kvpisc6qh5dkppcwbm5bg2q800xh2hma3vghz8xcycmdij1yf";
+    version = "1.0.2m";
+    sha256 = "03vvlfnxx4lhxc83ikfdl6jqph4h52y7lb7li03va6dkqrgg2vwc";
   };
 
   openssl_1_1_0 = common {
-    version = "1.1.0f";
-    sha256 = "0r97n4n552ns571diz54qsgarihrxvbn7kvyv8wjyfs9ybrldxqj";
+    version = "1.1.0g";
+    sha256 = "1bvka2wf33w2vxv7yw578nnjqyhz2b3chvfb0l4k2ffscw950kfy";
   };
 
 }
```

however a patch of ours doesn't apply:

```
applying patch /nix/store/5hg176hhc19mg8vm2rg3lv2j3vlj166b-nix-ssl-cert-file.patch
patching file crypto/x509/by_file.c
Hunk #1 FAILED at 97.
1 out of 1 hunk FAILED -- saving rejects to file crypto/x509/by_file.c.rej
```

cc @domenkozar who authored the patch, @obadz @fpletz 

please also backport the upgrade.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31144
