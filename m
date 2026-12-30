From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] openvino: enable structuredAttrs
Date: Wed, 30 Dec 2026 11:43:50 +0000
Message-ID: <609400.patch.5d388757751e@nixpkgs.nixlore.dev>
In-Reply-To: <609400@nixpkgs.nixlore.dev>
References: <609400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609400/commits/5d388757751edc03f94170df99b3585b20df8b58
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openvino/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/op/openvino/package.nix b/pkgs/by-name/op/openvino/package.nix
index 1b65fdea5f04..d54f9b4e1ca9 100644
--- a/pkgs/by-name/op/openvino/package.nix
+++ b/pkgs/by-name/op/openvino/package.nix
@@ -187,6 +187,8 @@ stdenv.mkDerivation (finalAttrs: {
     stdenv.cc.cc
   ];
 
+  __structuredAttrs = true;
+
   meta = {
     changelog = "https://github.com/openvinotoolkit/openvino/releases/tag/${finalAttrs.src.tag}";
     description = "Open-source toolkit for optimizing and deploying AI inference";
