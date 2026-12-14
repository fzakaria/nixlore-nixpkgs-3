From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/49] tinyxxd: enable strictDeps, structuredAttrs, use tag
Date: Mon, 14 Dec 2026 21:10:47 +0000
Message-ID: <602490.patch.53eefe7dceb6@nixpkgs.nixlore.dev>
In-Reply-To: <602490@nixpkgs.nixlore.dev>
References: <602490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602490/commits/53eefe7dceb6bcd5498194c92aaba4783ca89092
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214211047.wSihoBr2HrfCLOqVihi4o_hjzOM0Pey1V74trzyu9TI@z>

---
 pkgs/by-name/ti/tinyxxd/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ti/tinyxxd/package.nix b/pkgs/by-name/ti/tinyxxd/package.nix
index f41b9b15068f..44b683a6a170 100644
--- a/pkgs/by-name/ti/tinyxxd/package.nix
+++ b/pkgs/by-name/ti/tinyxxd/package.nix
@@ -13,10 +13,13 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     repo = "tinyxxd";
     owner = "xyproto";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-m6YQTaEhaPzV6iAMYir/PbMGiMzCBW0helOLZL0bjqQ=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ installShellFiles ];
 
   installFlags = [ "PREFIX=$(out)" ];
