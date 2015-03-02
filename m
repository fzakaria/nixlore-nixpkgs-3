From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] taskwarrior: enable bash completion
Date: Mon, 02 Mar 2015 08:18:23 +0000
Message-ID: <6626.patch.7ad4af120a74@nixpkgs.nixlore.dev>
In-Reply-To: <6626@nixpkgs.nixlore.dev>
References: <6626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6626/commits/7ad4af120a74e95883c6c73c2406ee9cd2cfbc8c
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By adding the missing link between the (already installed) completion
script and $out/etc/bash_completion.d/.

(cherry picked from commit 02458a939ac5cdf362a964656d2e5896f4693469)
---
 pkgs/applications/misc/taskwarrior/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/misc/taskwarrior/default.nix b/pkgs/applications/misc/taskwarrior/default.nix
index 51bb13eb55e1..35bba7ee28cc 100644
--- a/pkgs/applications/misc/taskwarrior/default.nix
+++ b/pkgs/applications/misc/taskwarrior/default.nix
@@ -13,6 +13,11 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake libuuid gnutls ];
 
+  postInstall = ''
+    mkdir -p "$out/etc/bash_completion.d"
+    ln -s "../../share/doc/task/scripts/bash/task.sh" "$out/etc/bash_completion.d/"
+  '';
+
   meta = {
     description = "GTD (getting things done) implementation";
     homepage = http://taskwarrior.org;
