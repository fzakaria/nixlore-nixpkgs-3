From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-cache: init at 0.3.4
Date: Tue, 18 Aug 2020 01:39:38 +0000
Message-ID: <77310.c675200313@nixpkgs.nixlore.dev>
In-Reply-To: <77310@nixpkgs.nixlore.dev>
References: <77310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77310#issuecomment-675200313
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`0.5.1` seems to work fine without any further changes.
```diff
diff --git a/pkgs/development/tools/rust/cargo-cache/default.nix b/pkgs/development/tools/rust/cargo-cache/default.nix
index 8c9bc4bffe5..f3756fe9468 100644
--- a/pkgs/development/tools/rust/cargo-cache/default.nix
+++ b/pkgs/development/tools/rust/cargo-cache/default.nix
@@ -2,16 +2,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "cargo-cache";
-  version = "0.4.3";
+  version = "0.5.1";
 
   src = fetchFromGitHub {
     owner = "matthiaskrgr";
     repo = pname;
     rev = version;
-    sha256 = "0xhm7jlqq9nl1r8plx51x7aisza665f28d9h649b62904mx2ad7k";
+    sha256 = "02d593w1x8160p4m3jwm1dyvv383cy7njijlcaw49jczxv5isqbi";
   };
 
-  cargoSha256 = "0gqhyav3dk8rbkcnq9m66z8gv60ipvc556zri6m1hps5jrffsfik";
+  cargoSha256 = "0wpg0phfavd8fxl36nvanldiysy5xpk99qpnsc1jd6dw4ml01mbi";
 
   buildInputs = lib.optional stdenv.isDarwin libiconv;
```

```
Cargo cache '/home/evanjs/.cargo':

Total:                           724.46 MB
  22 installed binaries:          95.66 MB
  Registry:                      591.76 MB
    2 registry indices:          275.47 MB
    2058 crate archives:         194.77 MB
    45 crate source checkouts:   121.52 MB
  Git db:                         37.03 MB
    13 bare git repos:            36.27 MB
    3 git repo checkouts:        765.72 KB

Clearing cache...

Size changed from 724.46 MB to 602.18 MB (-122.28 MB, -16.87%)
```


@jonringer @marsam think we could get this merged after it's bumped to `0.5.1`?
