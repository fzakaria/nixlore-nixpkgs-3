From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sing-box: mark insecure due to CVE-2026-161951
Date: Wed, 30 Dec 2026 07:40:51 +0000
Message-ID: <609326.patch.7fe6b2052289@nixpkgs.nixlore.dev>
In-Reply-To: <609326@nixpkgs.nixlore.dev>
References: <609326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609326/commits/7fe6b2052289ad6564609d1ae7321790dd777b54
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230074051.Qnqob0bsnOAvd_WvLlTdtg5HHLy0Kaib0zkHNVdaTVQ@z>

---
 pkgs/by-name/si/sing-box/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/si/sing-box/package.nix b/pkgs/by-name/si/sing-box/package.nix
index 51c5643abeb2..2dca0d108a6f 100644
--- a/pkgs/by-name/si/sing-box/package.nix
+++ b/pkgs/by-name/si/sing-box/package.nix
@@ -84,5 +84,8 @@ buildGoModule (finalAttrs: {
       moraxyc
     ];
     mainProgram = "sing-box";
+    knownVulnerabilities = [
+      "CVE-2026-161951: A trailing dot in a domain name can bypass routing rules"
+    ];
   };
 })
