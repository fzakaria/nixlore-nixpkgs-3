From: "Tuomas Tynkkynen" <tuomas.tynkkynen@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stdenv: Add isX86 helper to replace (isi686 || isx86_64)
Date: Thu, 14 May 2015 21:04:14 +0000
Message-ID: <7846.patch.878eaf2413c2@nixpkgs.nixlore.dev>
In-Reply-To: <7846@nixpkgs.nixlore.dev>
References: <7846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7846/commits/878eaf2413c245bf413ad892ac5a63b6af956b5c
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a relatively common operation to compare the current platform to
x86 platforms of both bitness.
---
 pkgs/stdenv/generic/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index 7efd2ead2f8f..59a991f769a3 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -216,6 +216,7 @@ let
               || system == "x86_64-freebsd"
               || system == "x86_64-openbsd"
               || system == "x86_64-solaris";
+      isX86 = isi686 || isx86_64;
       is64bit = system == "x86_64-linux"
              || system == "x86_64-darwin"
              || system == "x86_64-freebsd"
