From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] skypeforlinux: add additional mirror
Date: Wed, 29 Apr 2020 20:52:20 +0000
Message-ID: <86354.patch.32e43fc1ce6b@nixpkgs.nixlore.dev>
In-Reply-To: <86354@nixpkgs.nixlore.dev>
References: <86354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86354/commits/32e43fc1ce6b3601010bc36eb3b28cad7dab4e4b
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The university of chigaco keeps the binaries of old releases.

This reduces the change of #81868 and #85724 happening again in the
future.

(cherry picked from commit e4aab9cded57b7ac1c0e66a6892240f2ce86f4fe)
---
 .../networking/instant-messengers/skypeforlinux/default.nix      | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix b/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix
index 0fbbd4d0268a..7c3063bd2c71 100644
--- a/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix
+++ b/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix
@@ -62,6 +62,7 @@ let
       fetchurl {
         urls = [
           "https://repo.skype.com/deb/pool/main/s/skypeforlinux/skypeforlinux_${version}_amd64.deb"
+          "https://mirror.cs.uchicago.edu/skype/pool/main/s/skypeforlinux/skypeforlinux_${version}_amd64.deb"
           "https://web.archive.org/web/https://repo.skype.com/deb/pool/main/s/skypeforlinux/skypeforlinux_${version}_amd64.deb"
         ];
         sha256 = "1cnlwlp84942ywji3x60zvhijavazdxfym3rfzq3ysky28b6mn6i";
