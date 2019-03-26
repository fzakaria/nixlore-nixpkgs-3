From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] khal: disable tests on aarch64
Date: Tue, 26 Mar 2019 03:43:03 +0000
Message-ID: <58324.patch.d4f172c87f7c@nixpkgs.nixlore.dev>
In-Reply-To: <58324@nixpkgs.nixlore.dev>
References: <58324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58324/commits/d4f172c87f7c84f8d321c9b040f3ddf70ff1563d
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/khal/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/khal/default.nix b/pkgs/applications/misc/khal/default.nix
index bffea916824c..2e32bbd611a1 100644
--- a/pkgs/applications/misc/khal/default.nix
+++ b/pkgs/applications/misc/khal/default.nix
@@ -33,7 +33,7 @@ with python3.pkgs; buildPythonApplication rec {
     install -D misc/__khal $out/share/zsh/site-functions/__khal
   '';
 
-  doCheck = true;
+  doCheck = !stdenv.isAarch64;
 
   checkPhase = ''
     py.test
