From: "gyroninja" <ahiaao@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Added missing dependency needed for testing flent
Date: Sun, 28 Apr 2019 08:55:34 +0000
Message-ID: <60360.patch.f0d014b5e8c1@nixpkgs.nixlore.dev>
In-Reply-To: <60360@nixpkgs.nixlore.dev>
References: <60360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60360/commits/f0d014b5e8c109a179a9ac8a0268386fd9c622d2
X-GitHub-Login: ahiaao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/flent/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/flent/default.nix b/pkgs/applications/networking/flent/default.nix
index 2f97b39da60f..bc0a519a0eee 100644
--- a/pkgs/applications/networking/flent/default.nix
+++ b/pkgs/applications/networking/flent/default.nix
@@ -14,6 +14,8 @@ buildPythonApplication rec {
 
   buildInputs = [ sphinx ];
 
+  checkInputs = [ procps ];
+
   propagatedBuildInputs = [
     matplotlib
     procps
