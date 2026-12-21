From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] krb5: drop obsolete config.guess workaround
Date: Mon, 21 Dec 2026 06:13:23 +0000
Message-ID: <605356.patch.c6a6eba22e6b@nixpkgs.nixlore.dev>
In-Reply-To: <605356@nixpkgs.nixlore.dev>
References: <605356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605356/commits/c6a6eba22e6b110852063a18c52f6338d8ec6c6b
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream already uses uname from PATH on FreeBSD.

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/kr/krb5/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/kr/krb5/package.nix b/pkgs/by-name/kr/krb5/package.nix
index 82d6b2c3747a..6c17c71a7bc9 100644
--- a/pkgs/by-name/kr/krb5/package.nix
+++ b/pkgs/by-name/kr/krb5/package.nix
@@ -130,11 +130,6 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     substituteInPlace config/shlib.conf \
       --replace "'ld " "'${stdenv.cc.targetPrefix}ld "
-  ''
-  # this could be accomplished by updateAutotoolsGnuConfigScriptsHook, but that causes infinite recursion
-  # necessary for FreeBSD code path in configure
-  + ''
-    substituteInPlace ./config/config.guess --replace-fail /usr/bin/uname uname
   '';
 
   libFolders = [
