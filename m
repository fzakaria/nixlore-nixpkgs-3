From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mautrix-telegram: fix startup
Date: Thu, 12 Sep 2019 09:25:58 +0000
Message-ID: <68543.patch.54752cd3c4da@nixpkgs.nixlore.dev>
In-Reply-To: <68543@nixpkgs.nixlore.dev>
References: <68543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68543/commits/54752cd3c4da5a2505bae328702b15c4541816d4
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`setuptools` isn't propagated automatically anymore, see also #68314.
---
 pkgs/servers/mautrix-telegram/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/mautrix-telegram/default.nix b/pkgs/servers/mautrix-telegram/default.nix
index 7499f203136c..5ee491a0b8a0 100644
--- a/pkgs/servers/mautrix-telegram/default.nix
+++ b/pkgs/servers/mautrix-telegram/default.nix
@@ -28,6 +28,7 @@ buildPythonPackage rec {
     telethon-session-sqlalchemy
     pillow
     lxml
+    setuptools
   ];
 
   # `alembic` (a database migration tool) is only needed for the initial setup,
