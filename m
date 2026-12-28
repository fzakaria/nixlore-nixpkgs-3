From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libcaca: enable structuredAttrs
Date: Mon, 28 Dec 2026 22:51:10 +0000
Message-ID: <608701.patch.7348f0c02f85@nixpkgs.nixlore.dev>
In-Reply-To: <608701@nixpkgs.nixlore.dev>
References: <608701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608701/commits/7348f0c02f85aecd157a3b92db9c1d8ce7cfcb9e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcaca/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libcaca/package.nix b/pkgs/by-name/li/libcaca/package.nix
index aa87eaae3377..4101a095ee19 100644
--- a/pkgs/by-name/li/libcaca/package.nix
+++ b/pkgs/by-name/li/libcaca/package.nix
@@ -72,6 +72,8 @@ stdenv.mkDerivation (finalAttrs: {
     mv $bin/bin/caca-config $dev/bin/caca-config
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "http://caca.zoy.org/wiki/libcaca";
     description = "Graphics library that outputs text instead of pixels";
