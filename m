From: "vk-hr" <viktor.harhatt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] zoes: enable structured attributes
Date: Wed, 30 Dec 2026 13:45:12 +0000
Message-ID: <609436.patch.9dfb3c2c59e4@nixpkgs.nixlore.dev>
In-Reply-To: <609436@nixpkgs.nixlore.dev>
References: <609436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609436/commits/9dfb3c2c59e4d7c77c3b25ea56e4a8feca9ccac7
X-GitHub-Login: vk-hr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230134512.csQ0m4BwSrSpQowgbvCqmUYRyIMPWBUlndq-2oN66fI@z>

Assisted-by: OpenCode (Kimi K3.2 Flash)
---
 pkgs/by-name/zo/zoes/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/zo/zoes/package.nix b/pkgs/by-name/zo/zoes/package.nix
index cf22b34232d5..70a6a25881e4 100644
--- a/pkgs/by-name/zo/zoes/package.nix
+++ b/pkgs/by-name/zo/zoes/package.nix
@@ -98,6 +98,8 @@ let
   cefPath = "${cef}/Release";
 in
 rustPlatform.buildRustPackage {
+  __structuredAttrs = true;
+
   pname = "zoes";
   inherit version src;
   cargoRoot = "packages/desktop";
