From: "vipinus" <37501804+vipinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] moletun: enable strictDeps and structuredAttrs
Date: Wed, 16 Dec 2026 12:24:36 +0000
Message-ID: <603180.patch.67982b58b41a@nixpkgs.nixlore.dev>
In-Reply-To: <603180@nixpkgs.nixlore.dev>
References: <603180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603180/commits/67982b58b41ad997ca1a17df1e7f417fe1270c25
X-GitHub-Login: vipinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moletun/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/mo/moletun/package.nix b/pkgs/by-name/mo/moletun/package.nix
index 64cdaaa48609..9f44ff48bf94 100644
--- a/pkgs/by-name/mo/moletun/package.nix
+++ b/pkgs/by-name/mo/moletun/package.nix
@@ -21,6 +21,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "moletun";
   version = "2.3.1";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchurl {
     url = "https://dl.anyfq.com/mole/releases/v${finalAttrs.version}/MoleTun_${finalAttrs.version}_amd64.deb";
     hash = "sha256-fs59IdgwsQC73C45wkvxmnD9UHBVB5Z4MFD1NvSL5Kc=";
