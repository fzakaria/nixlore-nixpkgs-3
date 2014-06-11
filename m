From: =?utf-8?q?Benno_F=C3=BCnfst=C3=BCck?= <benno.fuenfstueck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell-pipes-text: new expression
Date: Wed, 11 Jun 2014 16:54:28 +0000
Message-ID: <2904.patch.0205ec7878f2@nixpkgs.nixlore.dev>
In-Reply-To: <2904@nixpkgs.nixlore.dev>
References: <2904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2904/commits/0205ec7878f2fdf8338bfe39c01fd94b98474eaf
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/haskell/pipes-text/default.nix  | 19 +++++++++++++++++++
 pkgs/top-level/haskell-packages.nix           |  2 ++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/development/libraries/haskell/pipes-text/default.nix

diff --git a/pkgs/development/libraries/haskell/pipes-text/default.nix b/pkgs/development/libraries/haskell/pipes-text/default.nix
new file mode 100644
index 000000000000..ac4a57348feb
--- /dev/null
+++ b/pkgs/development/libraries/haskell/pipes-text/default.nix
@@ -0,0 +1,19 @@
+{ cabal, pipes, pipesBytestring, pipesGroup, pipesParse, pipesSafe
+, profunctors, text, textStreamDecode, transformers
+}:
+
+cabal.mkDerivation (self: {
+  pname = "pipes-text";
+  version = "0.0.0.10";
+  sha256 = "05lrxfy6cma7g5h41c74sc22p1y38kzbmiagr3grxk5a5110vhr1";
+  buildDepends = [
+    pipes pipesBytestring pipesGroup pipesParse pipesSafe profunctors
+    text textStreamDecode transformers
+  ];
+  meta = {
+    homepage = "https://github.com/michaelt/text-pipes";
+    description = "Text pipes";
+    license = self.stdenv.lib.licenses.bsd3;
+    platforms = self.ghc.meta.platforms;
+  };
+})
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index ed1445e2e447..b1ea4059da50 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -1703,6 +1703,8 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
 
   pipesSafe = callPackage ../development/libraries/haskell/pipes-safe {};
 
+  pipesText = callPackage ../development/libraries/haskell/pipes-text {};
+
   pipesZlib = callPackage ../development/libraries/haskell/pipes-zlib {};
 
   polyparse = callPackage ../development/libraries/haskell/polyparse {};
