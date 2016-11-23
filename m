From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] errbot-plugin-githubhook: use mayflower fork
Date: Wed, 23 Nov 2016 17:17:59 +0000
Message-ID: <20659.patch.137c5ec72a7e@nixpkgs.nixlore.dev>
In-Reply-To: <20659@nixpkgs.nixlore.dev>
References: <20659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20659/commits/137c5ec72a7e825b4c19aac3f955e12803eb2541
X-GitHub-Login: oida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/errbot/plugins/githubhook.nix           | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/networking/errbot/plugins/githubhook.nix b/pkgs/applications/networking/errbot/plugins/githubhook.nix
index dfbdf07f1b55..bac90471341f 100644
--- a/pkgs/applications/networking/errbot/plugins/githubhook.nix
+++ b/pkgs/applications/networking/errbot/plugins/githubhook.nix
@@ -5,16 +5,12 @@ stdenv.mkDerivation rec {
   version = "2016-09-06";
 
   src = fetchFromGitHub {
-    owner = "daenney";
+    owner = "mayflower";
     repo = "err-githubhook";
-    rev = "3368cfcc2aa21b5b5563cea1cb877702bada3872";
-    sha256 = "0i5z9ilk17xcnmjlpxqfqg57wx8rriqrsp2qd1h9ikbyzhhldf09";
+    rev = "cc62f7f55942d3023ec960689fd1aab7ed0dde3a";
+    sha256 = "0imwsa2aab7abx9vn0p8mzrsbgydhljkk7491d66lms6lyf7h7lj";
   };
 
-  patches = [
-    ./githubhook-fix-config.patch
-  ];
-
   dontBuild = true;
   installPhase = ''
     mkdir -p $out
