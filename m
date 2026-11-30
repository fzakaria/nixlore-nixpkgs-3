From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] hss: remove explicit strictDeps / structuredAttrs
Date: Mon, 30 Nov 2026 16:58:59 +0000
Message-ID: <595670.patch.4faef7c68102@nixpkgs.nixlore.dev>
In-Reply-To: <595670@nixpkgs.nixlore.dev>
References: <595670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595670/commits/4faef7c6810276e223848062c2c15188f178c936
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hs/hss/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/hs/hss/package.nix b/pkgs/by-name/hs/hss/package.nix
index a8f96fe37463..a65245337534 100644
--- a/pkgs/by-name/hs/hss/package.nix
+++ b/pkgs/by-name/hs/hss/package.nix
@@ -25,8 +25,6 @@ buildRubyGem rec {
     bashNonInteractive
   ];
 
-  strictDeps = true;
-
   postInstall = ''
     substituteInPlace $GEM_HOME/gems/${gemName}-${version}/bin/hss \
       --replace-fail \
@@ -34,8 +32,6 @@ buildRubyGem rec {
         "'${openssh}/bin/ssh'"
   '';
 
-  __structuredAttrs = true;
-
   meta = {
     description = ''
       A SSH helper that uses regex and fancy expansion to dynamically manage SSH shortcuts.
