From: "Hoang Xuan Phu" <phuhimself@phunehehe.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] document workaround for sourcing autojump init file from zsh
Date: Sat, 21 Mar 2015 08:50:56 +0000
Message-ID: <6915.patch.4967e78dc809@nixpkgs.nixlore.dev>
In-Reply-To: <6915@nixpkgs.nixlore.dev>
References: <6915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6915/commits/4967e78dc809c62b938a62ee72b045f83df97a6f
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/autojump/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/autojump/default.nix b/pkgs/tools/misc/autojump/default.nix
index b0b82f3cc762..5f5baa17d425 100644
--- a/pkgs/tools/misc/autojump/default.nix
+++ b/pkgs/tools/misc/autojump/default.nix
@@ -1,6 +1,6 @@
 { fetchurl, stdenv, python, bash }:
 
-let 
+let
   version = "22.2.4";
 in
   stdenv.mkDerivation rec {
@@ -23,6 +23,8 @@ in
       cp -v $out/share/autojump/autojump.bash "$out/etc/bash_completion.d"
 
       # FIXME: What's the right place for `autojump.zsh'?
+      # This can be used as a workaround in .zshrc:
+      # . $(dirname $(readlink -f $HOME/.nix-profile/bin/autojump))/../share/autojump/autojump.zsh
     '';
 
     meta = {
