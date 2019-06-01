From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dapper: init at v0.4.1
Date: Sat, 01 Jun 2019 14:50:41 +0000
Message-ID: <62289.c497951025@nixpkgs.nixlore.dev>
In-Reply-To: <62289@nixpkgs.nixlore.dev>
References: <62289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62289#issuecomment-497951025
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to apply this diff that I made, and with that the version appears alright. I think we should do it this way, looks better:

```diff
diff --git a/pkgs/development/tools/dapper/default.nix b/pkgs/development/tools/dapper/default.nix
index 5d702cd5d71..e4b822253f2 100644
--- a/pkgs/development/tools/dapper/default.nix
+++ b/pkgs/development/tools/dapper/default.nix
@@ -17,6 +17,10 @@ buildGoPackage rec {
     sha256 = "03rmkmlvhmfwcln5v1rqww1kirxm0d1p58h6pj8f5fnhk9spb162";
   };
 
+  patchPhase = ''
+    substituteInPlace main.go --replace 0.0.0 ${version}
+  '';
+
   meta = with lib; {
     description = "Docker Build Wrapper";
     homepage = https://github.com/rancher/dapper;
@@ -25,4 +29,3 @@ buildGoPackage rec {
     maintainers = with maintainers; [ ngerstle ];
   };
 }
-
```
