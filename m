From: "dfjay" <mail@dfjay.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] eclipse-mat: set the window class on linux
Date: Fri, 14 Aug 2026 20:33:11 +0000
Message-ID: <552770.patch.20a5639eeb24@nixpkgs.nixlore.dev>
In-Reply-To: <552770@nixpkgs.nixlore.dev>
References: <552770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552770/commits/20a5639eeb24d1762392ed8f45d9331ab7e245bd
X-GitHub-Login: dfjay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The window's app_id is "Eclipse Memory Analyzer", which matches neither
the desktop file id nor the launcher's -name, so shells cannot map a
running window back to the entry and show no icon for it.

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/ec/eclipse-mat/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ec/eclipse-mat/package.nix b/pkgs/by-name/ec/eclipse-mat/package.nix
index 45cdb9606cae..025263e2c73b 100644
--- a/pkgs/by-name/ec/eclipse-mat/package.nix
+++ b/pkgs/by-name/ec/eclipse-mat/package.nix
@@ -101,6 +101,7 @@ stdenvNoCC.mkDerivation (
           "Development"
           "Profiling"
         ];
+        startupWMClass = "Eclipse Memory Analyzer";
       })
     ];
 
