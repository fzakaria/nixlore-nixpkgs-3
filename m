From: "Tobias Pflug" <tobias.pflug@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python-gui: init at 1.0.2
Date: Sun, 24 Apr 2016 19:13:28 +0000
Message-ID: <14958.patch.f77812e54b6a@nixpkgs.nixlore.dev>
In-Reply-To: <14958@nixpkgs.nixlore.dev>
References: <14958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14958/commits/f77812e54b6a4505e6906ceeb2f64b647e924a48
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7786a2443e61..ea1861c49e0e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -25790,9 +25790,16 @@ in modules // {
 
   neovim_gui = buildPythonPackage rec {
     name = "neovim-pygui-${self.neovim.version}";
+    version = "0.1.2";
     disabled = !isPy27;
 
-    src = self.neovim.src;
+    src = pkgs.fetchurl {
+      url = "https://github.com/neovim/python-gui/tarball/${version}";
+      name = "${name}.tar.bz";
+      sha256 = "1idi3qljd1rs8bdnhzvhs5f1i9pz1lndx7d1z048rsswl0bjg16s";
+    };
+
+    buildInputs = with self; [ neovim ];
 
     propagatedBuildInputs = [
       self.msgpack
