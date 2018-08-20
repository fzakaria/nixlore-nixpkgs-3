From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Help w/ `pijul: 0.8.0 -> 0.10.0`: error: the lock file needs to be updated but --frozen was passed to prevent this
Date: Mon, 20 Aug 2018 05:54:03 +0000
Message-ID: <45367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45367
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I'm trying to update to the latest release of `pijul` (`pijul: 0.8.0 -> 0.10.0`), but running into an issue with `buildRustPackage` + `cargo`.

cc: @P-E-Meunier 

Diff:
```diff
diff --git a/pkgs/applications/version-management/pijul/default.nix b/pkgs/applications/version-management/pijul/default.nix
index 1a8fe6f5fe5..323ec7f0f56 100644
--- a/pkgs/applications/version-management/pijul/default.nix
+++ b/pkgs/applications/version-management/pijul/default.nix
@@ -4,21 +4,19 @@ with rustPlatform;
 
 buildRustPackage rec {
   name = "pijul-${version}";
-  version = "0.8.0";
+  version = "0.10.0";
 
   src = fetchurl {
     url = "https://pijul.org/releases/${name}.tar.gz";
-    sha256 = "00pi03yp2bgnjpsz2hgaapxfw2i4idbjqc88cagpvn4yr1612wqx";
+    sha256 = "1lkipcp83rfsj9yqddvb46dmqdf2ch9njwvjv8f3g91rmfjcngys";
   };
 
-  sourceRoot = "${name}/pijul";
-
   buildInputs = stdenv.lib.optionals stdenv.isDarwin
     (with darwin.apple_sdk.frameworks; [ Security ]);
 
   doCheck = false;
 
-  cargoSha256 = "1cnr08qbpia3336l37k1jli20d7kwnrw2gys8s9mg271cb4vdx03";
+  cargoSha256 = "1419mlxa4p53hm5qzfd1yi2k0n1bcv8kaslls1nyx661vknhfamw";
 
   meta = with stdenv.lib; {
     description = "A distributed version control system";
```

Result:
```
builder for '/nix/store/5f0cafj9crj1ibcxfhykkisz6n3jnwv8-pijul-0.10.0.drv' failed with exit code 101; last 9 log lines:
  unpacking sources
  unpacking source archive /nix/store/3s6vdyzkly0mzhgbg2xq08n6mqrzgf2z-pijul-0.10.0.tar.gz
  source root is pijul-0.10.0
  unpacking source archive /nix/store/j36ha3n1ppvkfcksv3f978wanxvqnir3-pijul-0.10.0-vendor
  patching sources
  configuring
  building
  Running cargo build --release 
  error: the lock file needs to be updated but --frozen was passed to prevent this
```

Any suggestions?

Should we be switching to `buildRustCrate`? https://pijul.org/2017/12/12/buildrustcrate/

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45367
