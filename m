From: "Daniel Bergey" <bergey@teallabs.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] all firejail local includes should look in /etc/firejail
Date: Sat, 26 Oct 2019 03:14:12 +0000
Message-ID: <72004.patch.0d58801fd6e9@nixpkgs.nixlore.dev>
In-Reply-To: <72004@nixpkgs.nixlore.dev>
References: <72004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72004/commits/0d58801fd6e918273b2406cdf951c4e730691c09
X-GitHub-Login: bergey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The firejail package does not have any .local files, so it should be
safe to replace all these includes with the absolute path /etc/firejail/*.local.
---
 pkgs/os-specific/linux/firejail/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/firejail/default.nix b/pkgs/os-specific/linux/firejail/default.nix
index 28528f48efb3..e7d38fc09bbf 100644
--- a/pkgs/os-specific/linux/firejail/default.nix
+++ b/pkgs/os-specific/linux/firejail/default.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation {
   # We need to set the directory for the .local override files back to
   # /etc/firejail so we can actually override them
   postInstall = ''
-    sed -E -e 's@^include (.*)(/firejail/.*.local)$@include /etc\2@g' -i $out/etc/firejail/*.profile
+    sed -E -e 's@^include (.*/)?(.*.local)$@include /etc/firejail/\2@g' -i $out/etc/firejail/*.profile
   '';
 
   # At high parallelism, the build sometimes fails with:
