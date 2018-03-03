From: "Louis Taylor" <louis@kragniz.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/networking: add hostname to /etc/hosts by default
Date: Sat, 03 Mar 2018 19:09:35 +0000
Message-ID: <36261.patch.224f5bea6bc1@nixpkgs.nixlore.dev>
In-Reply-To: <36261@nixpkgs.nixlore.dev>
References: <36261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36261/commits/224f5bea6bc1fc3ffee6b055c68301bc0d45fee2
X-GitHub-Login: kragniz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #1248.
---
 nixos/modules/config/networking.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
index 4101ef82f3e1..0790b53b21a8 100644
--- a/nixos/modules/config/networking.nix
+++ b/nixos/modules/config/networking.nix
@@ -213,6 +213,10 @@ in
               otherHosts = allToString ( removeAttrs cfg.hosts [ "127.0.0.1" "::1" ]);
           in
           ''
+            127.0.0.1 ${cfg.hostName}
+            ${optionalString cfg.enableIPv6 ''
+              ::1 ${userLocalHosts6} ${cfg.hostName}
+            ''}
             127.0.0.1 ${userLocalHosts} localhost
             ${optionalString cfg.enableIPv6 ''
               ::1 ${userLocalHosts6} localhost
