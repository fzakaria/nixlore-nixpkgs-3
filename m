From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] use realBuilder for mkDerivation
Date: Sun, 27 May 2018 18:39:55 +0000
Message-ID: <41147.patch.4fb68c337540@nixpkgs.nixlore.dev>
In-Reply-To: <41147@nixpkgs.nixlore.dev>
References: <41147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41147/commits/4fb68c337540bd9267a252a4af098395b2c7c740
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index 0057a9e3fbe0..b3740a219fb8 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -74,7 +74,7 @@ let
   name_ = baseNameOf (toString url);
 in
 stdenvNoCC.mkDerivation {
-  builder = "builtin:fetchurl";
+  realBuilder = "builtin:fetchurl";
   preferLocalBuild = true;
   impureEnvVars = [
     # We borrow these environment variables from the caller to allow
