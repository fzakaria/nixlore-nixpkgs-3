From: "devhell" <^@regexmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freerdpUnstable: 1.2.0-beta1+andoid7 -> git master
Date: Sat, 07 May 2016 15:16:24 +0000
Message-ID: <15290.patch.72c09517782e@nixpkgs.nixlore.dev>
In-Reply-To: <15290@nixpkgs.nixlore.dev>
References: <15290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15290/commits/72c09517782eff1c4dd3b19ce7d2baf15b47c5d4
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FreeRDP's git master branch has seen many improvements, specifically in
respects to terminal server gateway support which has been very limited
in previous versions. Also, the release cycle seems to be very slow
which makes it difficult to get the newest features and fixes.

Built and tested locally (tested gateway support too which finally works)
---
 pkgs/applications/networking/remote/freerdp/unstable.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/remote/freerdp/unstable.nix b/pkgs/applications/networking/remote/freerdp/unstable.nix
index cc6ec9bd2315..b07e84014f53 100644
--- a/pkgs/applications/networking/remote/freerdp/unstable.nix
+++ b/pkgs/applications/networking/remote/freerdp/unstable.nix
@@ -11,8 +11,8 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "FreeRDP";
     repo = "FreeRDP";
-    rev = "1.2.0-beta1+android7";
-    sha256 = "08nn18jydblrif1qs92pakzd3ww7inr0i378ssn1bjp09lm1bkk0";
+    rev = "f8285956097451f829d7da3455c45e3de39092e6";
+    sha256 = "0iz3a2y6sj4w433259widchrc1bld5wkkpb040gpiz0avdm4nw89";
   };
 
   patches = [
