From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pacemaker: enable structuredAttrs
Date: Sat, 26 Dec 2026 21:43:05 +0000
Message-ID: <607783.patch.88c01c1ea92e@nixpkgs.nixlore.dev>
In-Reply-To: <607783@nixpkgs.nixlore.dev>
References: <607783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607783/commits/88c01c1ea92eac9b1719c8e9886058bafb037e10
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pacemaker/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pa/pacemaker/package.nix b/pkgs/by-name/pa/pacemaker/package.nix
index 623acaf141d2..86ed29f4ea3b 100644
--- a/pkgs/by-name/pa/pacemaker/package.nix
+++ b/pkgs/by-name/pa/pacemaker/package.nix
@@ -138,6 +138,8 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (nixosTests) pacemaker;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://clusterlabs.org/pacemaker/";
     description = "Open source, high availability resource manager suitable for both small and large clusters";
