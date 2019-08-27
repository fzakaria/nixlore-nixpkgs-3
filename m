From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hash mismatch when deriving Pango
Date: Tue, 27 Aug 2019 02:23:20 +0000
Message-ID: <67537.c525107998@nixpkgs.nixlore.dev>
In-Reply-To: <67537@nixpkgs.nixlore.dev>
References: <67537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67537#issuecomment-525107998
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can verify the hash of the patch changed
```diff
diff --git a/pkgs/development/libraries/pango/default.nix b/pkgs/development/libraries/pango/default.nix
index b67db91ef64..78e18349986 100644
--- a/pkgs/development/libraries/pango/default.nix
+++ b/pkgs/development/libraries/pango/default.nix
@@ -40,7 +40,7 @@ in stdenv.mkDerivation rec {
     (fetchurl {
       # Add gobject-2 to .pc file
       url = "https://gitlab.gnome.org/GNOME/pango/commit/546f4c242d6f4fe312de3b7c918a848e5172e18d.patch";
-      sha256 = "034na38cq98vk8gggn3yfr65jmv3jgig8d25zg89wydrandp14yr";
+      sha256 = "1819sa84m0dvzbn9fa3z8jc4ypv0yyx006pwsyv0skxk2437w9fc";
     })
   ];
 
```
