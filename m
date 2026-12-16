From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust-bindgen: enable strictDeps, enable structuredAttrs
Date: Wed, 16 Dec 2026 20:04:28 +0000
Message-ID: <603387.patch.d1e7e588cdaa@nixpkgs.nixlore.dev>
In-Reply-To: <603387@nixpkgs.nixlore.dev>
References: <603387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603387/commits/d1e7e588cdaa2c8294e469b016b1e3e38617e9e5
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is just the wrapper
---
 pkgs/development/tools/rust/bindgen/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/rust/bindgen/default.nix b/pkgs/development/tools/rust/bindgen/default.nix
index 7bbd96839817..441479a42a8e 100644
--- a/pkgs/development/tools/rust/bindgen/default.nix
+++ b/pkgs/development/tools/rust/bindgen/default.nix
@@ -28,6 +28,8 @@ let
       {
         pname = "rust-bindgen";
         inherit (rust-bindgen-unwrapped) version;
+        strictDeps = true;
+        __structuredAttrs = true;
         meta = rust-bindgen-unwrapped.meta // {
           longDescription = rust-bindgen-unwrapped.meta.longDescription + ''
             This version of bindgen is wrapped with the required compiler flags
