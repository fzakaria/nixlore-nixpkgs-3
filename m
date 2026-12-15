From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zitadel: mark as insecure
Date: Tue, 15 Dec 2026 16:38:51 +0000
Message-ID: <602847.patch.eff2e948a99e@nixpkgs.nixlore.dev>
In-Reply-To: <602847@nixpkgs.nixlore.dev>
References: <602847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602847/commits/eff2e948a99e87ddc40a2dfbd62a1e688a27deb6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2.71.7 is affected by multiple CVEs reported by the nixpkgs security
tracker. CVEs whose advisories exclude 2.x are not listed.

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit bbca6a4759b8816b5b73fdf05b9d6a6ad94d1b18)
---
 pkgs/by-name/zi/zitadel/package.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/by-name/zi/zitadel/package.nix b/pkgs/by-name/zi/zitadel/package.nix
index 0906e905a638..0caeffbb724c 100644
--- a/pkgs/by-name/zi/zitadel/package.nix
+++ b/pkgs/by-name/zi/zitadel/package.nix
@@ -158,5 +158,21 @@ buildGoModule rec {
     license = lib.licenses.asl20;
     sourceProvenance = [ lib.sourceTypes.fromSource ];
     maintainers = [ lib.maintainers.nrabulinski ];
+    knownVulnerabilities = [
+      "CVE-2026-27840: truncated opaque tokens are still valid"
+      "CVE-2026-27945: potential SSRF via Actions"
+      "CVE-2026-27946: users can self-verify email/phone via UpdateHumanUser API"
+      "CVE-2026-33132: missing enforcement of organization scopes"
+      "CVE-2026-54693: users can self-verify email/phone via API"
+      "CVE-2026-55669: missing token audience (aud) validation in JWT IdP provider"
+      "CVE-2026-55670: cross-tenant user leakage via recycled identifiers"
+      "CVE-2026-55672: missing client_id binding in OIDC code exchange and refresh token flows"
+      "CVE-2026-56664: missing token lifecycle (exp and iat) validation in JWT IdP provider"
+      "CVE-2026-56666: email auto-linking does not check IdP-side email verification"
+      "CVE-2026-56668: unauthorized token privilege escalation in OAuth2 token exchange"
+      "CVE-2026-76081: improper role revocation on granted projects during multiple role deletions"
+      "CVE-2026-105214: SSRF via organization domain HTTP verification"
+      "CVE-2026-105215: account pre-hijacking via forged external IdP callback"
+    ];
   };
 }
