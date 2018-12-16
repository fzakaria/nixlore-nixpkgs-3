From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libosmium: 2.14.2 -> 2.15.0
Date: Sun, 16 Dec 2018 01:30:18 +0000
Message-ID: <52237.c447610588@nixpkgs.nixlore.dev>
In-Reply-To: <52237@nixpkgs.nixlore.dev>
References: <52237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52237#issuecomment-447610588
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (osmium-tool 1.10.0 has been released by upstream past Monday.)

Yeah, with
```patch
diff --git a/pkgs/applications/misc/osmium-tool/default.nix b/pkgs/applications/misc/osmium-tool/default.nix
index 36e58cf5070..2b35cb77038 100644
--- a/pkgs/applications/misc/osmium-tool/default.nix
+++ b/pkgs/applications/misc/osmium-tool/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   name = "osmium-tool-${version}";
-  version = "1.9.1";
+  version = "1.10.0";
 
   src = fetchFromGitHub {
     owner = "osmcode";
     repo = "osmium-tool";
     rev = "v${version}";
-    sha256 = "1cwabjbrdpqbi2gl7448sgniiwwa73avi9l6pnvh4r0jia2wi5wk";
+    sha256 = "1balhz78nva0agmbp8n9vg8fhmdssnd9fjxj20bpw7b45mxhjc20";
   };
 
   nativeBuildInputs = [ cmake ];

```

osmium-tool builds fine and seems to work. (Tried `osmium --version`, `osmium --help`, `osmium fileinfo --help`, `osmium fileinfo path/to/some.osh.pbf`, `osmium fileinfo --extended path/to/some.osh.pbf`.)
