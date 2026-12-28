From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tinyauth: set 'NO_COLOR'
Date: Mon, 28 Dec 2026 19:12:33 +0000
Message-ID: <608616.patch.12c72b16d216@nixpkgs.nixlore.dev>
In-Reply-To: <608616@nixpkgs.nixlore.dev>
References: <608616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608616/commits/12c72b16d2161d611cbb2d337077e9085753b3c0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd automatically strips ANSI escape codes in its pager, but *does*
store them in journal.

This makes (plaintext) processing of TinyAuth logs annoying, as it
outputs colored output by default. Thankfully it honors `NO_COLOR` [1].

[1]: https://github.com/tinyauthapp/tinyauth/issues/1304

(cherry picked from commit 6a6eb774ab295eb72b651439eef37552723c7174)
---
 nixos/modules/services/security/tinyauth.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/security/tinyauth.nix b/nixos/modules/services/security/tinyauth.nix
index 17b9826da813..dc157eab26ca 100644
--- a/nixos/modules/services/security/tinyauth.nix
+++ b/nixos/modules/services/security/tinyauth.nix
@@ -180,6 +180,7 @@ in
         TINYAUTH_DATABASE_PATH = "${cfg.dataDir}/tinyauth.db";
         TINYAUTH_RESOURCES_PATH = "${cfg.dataDir}/resources";
         TINYAUTH_SERVER_SOCKETPATH = mkIf cfg.enableUnixSocket "%t/tinyauth/tinyauth.sock";
+        NO_COLOR = "1";
       };
 
       serviceConfig = {
