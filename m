From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixos/sabnzbd: inherit package maintainers
Date: Mon, 21 Dec 2026 19:37:15 +0000
Message-ID: <605668.patch.6e49ad8b7e80@nixpkgs.nixlore.dev>
In-Reply-To: <605668@nixpkgs.nixlore.dev>
References: <605668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605668/commits/6e49ad8b7e80bc6061f8da6517794c847bb6ea7b
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221193715.-lqmX8c5ZN7FVQqdqMDRp0Qd5E5q2bWKpsKgTK4rq60@z>

---
 nixos/modules/services/networking/sabnzbd/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/networking/sabnzbd/default.nix b/nixos/modules/services/networking/sabnzbd/default.nix
index a318dcff6140..9634aeb46df5 100644
--- a/nixos/modules/services/networking/sabnzbd/default.nix
+++ b/nixos/modules/services/networking/sabnzbd/default.nix
@@ -59,6 +59,8 @@ let
 in
 
 {
+  meta.maintainers = pkgs.sabnzbd.meta.maintainers;
+
   options = {
     services.sabnzbd = {
       enable = mkEnableOption "the sabnzbd server";
