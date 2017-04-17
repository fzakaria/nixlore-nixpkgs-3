From: "Nick Novitski" <code@nicknovitski.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] elm-format: symlink latest version to `bin/elm-format`
Date: Mon, 17 Apr 2017 16:25:38 +0000
Message-ID: <24971.patch.6553da79ef8a@nixpkgs.nixlore.dev>
In-Reply-To: <24971@nixpkgs.nixlore.dev>
References: <24971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24971/commits/6553da79ef8a1cbf776a74bbde15bb93d2d09632
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/elm/packages/elm-format.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/elm/packages/elm-format.nix b/pkgs/development/compilers/elm/packages/elm-format.nix
index 48eafff6f724..d5b7b1146cbd 100644
--- a/pkgs/development/compilers/elm/packages/elm-format.nix
+++ b/pkgs/development/compilers/elm/packages/elm-format.nix
@@ -29,6 +29,9 @@ mkDerivation {
     tasty-hunit tasty-quickcheck text union-find wl-pprint
   ];
   jailbreak = true;
+  postInstall = ''
+    ln -s $out/bin/elm-format-0.18 $out/bin/elm-format
+    '';
   homepage = "http://elm-lang.org";
   description = "A source code formatter for Elm";
   license = stdenv.lib.licenses.bsd3;
