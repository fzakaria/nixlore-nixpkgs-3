From: "Yorick" <yorickvanpelt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayland: separateDebugInfo = true
Date: Thu, 31 Jan 2019 14:51:43 +0000
Message-ID: <54993.patch.be5181bc479a@nixpkgs.nixlore.dev>
In-Reply-To: <54993@nixpkgs.nixlore.dev>
References: <54993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54993/commits/be5181bc479a36d499c56af1a7d0cf9cdb50a6fd
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/wayland/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/wayland/default.nix b/pkgs/development/libraries/wayland/default.nix
index 25cbde63129b..8a5a5dc070ed 100644
--- a/pkgs/development/libraries/wayland/default.nix
+++ b/pkgs/development/libraries/wayland/default.nix
@@ -15,6 +15,8 @@ stdenv.mkDerivation rec {
     sha256 = "1xajhxad43izq9f7sbww1hlg42nayijy8xnp21kgpk09c6sw4wjf";
   };
 
+  separateDebugInfo = true;
+
   configureFlags = [
     "--disable-documentation"
   ] ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
