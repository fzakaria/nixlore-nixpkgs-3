From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proton-vpn: disable Python metadata check
Date: Fri, 25 Dec 2026 13:17:42 +0000
Message-ID: <607213.patch.b1ab9bf05211@nixpkgs.nixlore.dev>
In-Reply-To: <607213@nixpkgs.nixlore.dev>
References: <607213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607213/commits/b1ab9bf0521140d7c66f0687cbfe4ca337c333cd
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/pr/proton-vpn/linux.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pr/proton-vpn/linux.nix b/pkgs/by-name/pr/proton-vpn/linux.nix
index 728894078217..233c35e8b6e3 100644
--- a/pkgs/by-name/pr/proton-vpn/linux.nix
+++ b/pkgs/by-name/pr/proton-vpn/linux.nix
@@ -110,6 +110,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "test_high_contrast_toggle"
   ];
 
+  # Python project is called proton-vpn-gtk-app
+  dontCheckPythonMetadata = true;
+
   passthru.updateScript = nix-update-script { };
 
   meta = meta // {
