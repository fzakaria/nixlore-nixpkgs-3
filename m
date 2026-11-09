From: "JuanQ" <87898162+juanqp07@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/21] nori-cli: add libsoup3 to FHS runtime
Date: Mon, 09 Nov 2026 19:16:55 +0000
Message-ID: <585652.patch.a4228edd368c@nixpkgs.nixlore.dev>
In-Reply-To: <585652@nixpkgs.nixlore.dev>
References: <585652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585652/commits/a4228edd368c5404e0738cd66d14759ac7050d45
X-GitHub-Login: juanqp07
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261109191655.x8d_l0v88rdFynagBlnVsp1RDDdhU7wYCBTsnhTRA68@z>

---
 pkgs/by-name/no/nori-cli/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/no/nori-cli/package.nix b/pkgs/by-name/no/nori-cli/package.nix
index 4a4103fcbf02..c3b4ec3afaba 100644
--- a/pkgs/by-name/no/nori-cli/package.nix
+++ b/pkgs/by-name/no/nori-cli/package.nix
@@ -7,6 +7,7 @@
   buildFHSEnv,
   appimageTools,
   alsa-lib,
+  libsoup_3,
   webkitgtk_4_1,
   cacert,
   nix-update-script,
@@ -62,6 +63,7 @@ buildFHSEnv (
       ++ [
         alsa-lib
         webkitgtk_4_1
+        libsoup_3
       ];
 
     profile = ''
