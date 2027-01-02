From: "init0-lux" <init0.lux@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mediawriter: enable KDE desktop styling for Qt Quick controls
Date: Sat, 02 Jan 2027 17:21:50 +0000
Message-ID: <610689.patch.20829ea2f63a@nixpkgs.nixlore.dev>
In-Reply-To: <610689@nixpkgs.nixlore.dev>
References: <610689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610689/commits/20829ea2f63a668608357680504077a9017535cb
X-GitHub-Login: init0-lux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/me/mediawriter/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/me/mediawriter/package.nix b/pkgs/by-name/me/mediawriter/package.nix
index 4a1ac02fe0de..4a76cd6549cf 100644
--- a/pkgs/by-name/me/mediawriter/package.nix
+++ b/pkgs/by-name/me/mediawriter/package.nix
@@ -5,6 +5,7 @@
   appstream-glib,
   cmake,
   fetchFromGitHub,
+  kdePackages,
   qt6,
   udisks,
   xz,
@@ -26,6 +27,8 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.wrapQtAppsHook
   ];
 
+  buildInputs = [ kdePackages.kirigami ];
+
   propagatedBuildInputs = [
     adwaita-qt6
     appstream-glib
