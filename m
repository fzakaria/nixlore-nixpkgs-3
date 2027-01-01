From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] x16.rom: unmark broken on darwin
Date: Fri, 01 Jan 2027 12:11:45 +0000
Message-ID: <610126.patch.e94fa9483ca6@nixpkgs.nixlore.dev>
In-Reply-To: <610126@nixpkgs.nixlore.dev>
References: <610126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610126/commits/e94fa9483ca6b11dd4b7fc8ec62768c2cd79454d
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/x1/x16/rom.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/x1/x16/rom.nix b/pkgs/by-name/x1/x16/rom.nix
index e3a80a6daf62..6ef22105f05d 100644
--- a/pkgs/by-name/x1/x16/rom.nix
+++ b/pkgs/by-name/x1/x16/rom.nix
@@ -58,6 +58,5 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ pluiedev ];
     inherit (cc65.meta) platforms;
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
