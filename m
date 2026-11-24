From: "81reap" <prayag.bhakar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] accountsservice: return TRUE from methods disabled for immutable users
Date: Tue, 24 Nov 2026 16:11:34 +0000
Message-ID: <592634.patch.d39ecf019dcd@nixpkgs.nixlore.dev>
In-Reply-To: <592634@nixpkgs.nixlore.dev>
References: <592634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592634/commits/d39ecf019dcd27af9e546cb45792c23e7dc4183b
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The D-Bus method handlers return gboolean, but the guards in Disable-methods-that-change-files-in-etc.patch end with a bare return. GDBus then gets an undefined value after the error reply is sent.

With `users.mutableUsers = false`, a call such as `SetRealName` on one's own account crashes accounts-daemon in `g_object_unref`. GCC 14 reports this as an error, and `-Wno-error=return-mismatch` hid it.

Drop that flag, so the compiler catches this mistake again.

Assisted-By: Claude Code Opus 5.5
---
 ...able-methods-that-change-files-in-etc.patch | 18 +++++++++---------
 pkgs/by-name/ac/accountsservice/package.nix    |  1 -
 2 files changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ac/accountsservice/Disable-methods-that-change-files-in-etc.patch b/pkgs/by-name/ac/accountsservice/Disable-methods-that-change-files-in-etc.patch
index 23e1de95fdff..86185b4c077b 100644
--- a/pkgs/by-name/ac/accountsservice/Disable-methods-that-change-files-in-etc.patch
+++ b/pkgs/by-name/ac/accountsservice/Disable-methods-that-change-files-in-etc.patch
@@ -19,7 +19,7 @@ index 861430f..aefaf2d 100644
  {
 +        if (getenv("NIXOS_USERS_PURE")) {
 +                throw_error (context, ERROR_NOT_SUPPORTED, "Modifying users not supported without users.mutableUsers");
-+                return;
++                return TRUE;
 +        }
 +
          Daemon *daemon = (Daemon *) accounts;
@@ -31,7 +31,7 @@ index 861430f..aefaf2d 100644
  {
 +        if (getenv("NIXOS_USERS_PURE")) {
 +                throw_error (context, ERROR_NOT_SUPPORTED, "Modifying users not supported without users.mutableUsers");
-+                return;
++                return TRUE;
 +        }
 +
          Daemon *daemon = (Daemon *) accounts;
@@ -47,7 +47,7 @@ index 28170db..df947a1 100644
  {
 +        if (getenv("NIXOS_USERS_PURE")) {
 +                throw_error (context, ERROR_NOT_SUPPORTED, "Modifying users not supported without users.mutableUsers");
-+                return;
++                return TRUE;
 +        }
 +
          User *user = (User *) auser;
@@ -59,7 +59,7 @@ index 28170db..df947a1 100644
  {
 +        if (getenv("NIXOS_USERS_PURE")) {
 +                throw_error (context, ERROR_NOT_SUPPORTED, "Modifying users not supported without users.mutableUsers");
-+                return;
++                return TRUE;
 +        }
 +
          User *user = (User *) auser;
@@ -71,7 +71,7 @@ index 28170db..df947a1 100644
  {
 +        if (getenv("NIXOS_USERS_PURE")) {
 +                throw_error (context, ERROR_NOT_SUPPORTED, "Modifying users not supported without users.mutableUsers");
-+                return;
++                return TRUE;
 +        }
 +
          User *user = (User *) auser;
@@ -83,7 +83,7 @@ index 28170db..df947a1 100644
  {
 +        if (getenv("NIXOS_USERS_PURE")) {
 +                throw_error (context, ERROR_NOT_SUPPORTED, "Modifying users not supported without users.mutableUsers");
-+                return;
++                return TRUE;
 +        }
 +
          User *user = (User *) auser;
@@ -95,7 +95,7 @@ index 28170db..df947a1 100644
  {
 +        if (getenv("NIXOS_USERS_PURE")) {
 +                throw_error (context, ERROR_NOT_SUPPORTED, "Modifying users not supported without users.mutableUsers");
-+                return;
++                return TRUE;
 +        }
 +
          User *user = (User *) auser;
@@ -107,7 +107,7 @@ index 28170db..df947a1 100644
  {
 +        if (getenv("NIXOS_USERS_PURE")) {
 +                throw_error (context, ERROR_NOT_SUPPORTED, "Modifying users not supported without users.mutableUsers");
-+                return;
++                return TRUE;
 +        }
 +
          User *user = (User *) auser;
@@ -119,7 +119,7 @@ index 28170db..df947a1 100644
  {
 +        if (getenv("NIXOS_USERS_PURE")) {
 +                throw_error (context, ERROR_NOT_SUPPORTED, "Modifying users not supported without users.mutableUsers");
-+                return;
++                return TRUE;
 +        }
 +
          User *user = (User *) auser;
diff --git a/pkgs/by-name/ac/accountsservice/package.nix b/pkgs/by-name/ac/accountsservice/package.nix
index 3eb9907c5487..344c9ecb5707 100644
--- a/pkgs/by-name/ac/accountsservice/package.nix
+++ b/pkgs/by-name/ac/accountsservice/package.nix
@@ -89,7 +89,6 @@ stdenv.mkDerivation (finalAttrs: {
         NIX_CFLAGS_COMPILE = toString [
           "-Wno-error=deprecated-declarations"
           "-Wno-error=implicit-function-declaration"
-          "-Wno-error=return-mismatch"
         ];
       };
 
