From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] lkl: bc & python are native build inputs
Date: Tue, 23 May 2017 23:10:18 +0000
Message-ID: <26040.patch.e983d4306e2a@nixpkgs.nixlore.dev>
In-Reply-To: <26040@nixpkgs.nixlore.dev>
References: <26040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26040/commits/e983d4306e2a72774411f813b2dd1348a034a417
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/lkl/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/lkl/default.nix b/pkgs/applications/virtualization/lkl/default.nix
index 878c10e01dcf..d99377a32335 100644
--- a/pkgs/applications/virtualization/lkl/default.nix
+++ b/pkgs/applications/virtualization/lkl/default.nix
@@ -4,7 +4,9 @@ stdenv.mkDerivation rec {
   name = "lkl-${stdenv.lib.substring 0 7 rev}";
   rev  = "d74707304d4e4614081ae2a612a833aeb46622b5";
 
-  buildInputs = [ bc python fuse libarchive ];
+  nativeBuildInputs = [ bc python ];
+
+  buildInputs = [ fuse libarchive ];
 
   src = fetchFromGitHub {
     inherit rev;
