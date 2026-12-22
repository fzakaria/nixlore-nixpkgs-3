From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keepassxc-go: enable structuredAttrs
Date: Tue, 22 Dec 2026 02:25:31 +0000
Message-ID: <605819.patch.e0b55b6bbcb8@nixpkgs.nixlore.dev>
In-Reply-To: <605819@nixpkgs.nixlore.dev>
References: <605819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605819/commits/e0b55b6bbcb84c83eb01a44f4dd6e660fd38e267
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222022531.HLhsFt5Ybm5Xi6f60dw-8SEdRQjQWrwnZpp8_Y2AIkA@z>

---
 pkgs/by-name/ke/keepassxc-go/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ke/keepassxc-go/package.nix b/pkgs/by-name/ke/keepassxc-go/package.nix
index 11356e8dcbfa..ba65c9f85806 100644
--- a/pkgs/by-name/ke/keepassxc-go/package.nix
+++ b/pkgs/by-name/ke/keepassxc-go/package.nix
@@ -34,6 +34,8 @@ buildGoModule (finalAttrs: {
       --zsh <($out/bin/keepassxc-go completion zsh)
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Library and basic CLI tool to interact with KeepassXC via unix socket";
     homepage = "https://github.com/MarkusFreitag/keepassxc-go";
