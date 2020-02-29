From: "Pavel Goran" <me@pvgoran.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/pykms: add SyslogIdentifier
Date: Sat, 29 Feb 2020 12:33:38 +0000
Message-ID: <81366.patch.c678d68cdb98@nixpkgs.nixlore.dev>
In-Reply-To: <81366@nixpkgs.nixlore.dev>
References: <81366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81366/commits/c678d68cdb98cfbaca4abb9b53991ee86ebe89a7
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/pykms.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/pykms.nix b/nixos/modules/services/misc/pykms.nix
index 25aa27ae7673..d6aeae48ccb6 100644
--- a/nixos/modules/services/misc/pykms.nix
+++ b/nixos/modules/services/misc/pykms.nix
@@ -82,6 +82,7 @@ in {
         ]);
         ProtectHome = "tmpfs";
         WorkingDirectory = libDir;
+        SyslogIdentifier = "pykms";
         Restart = "on-failure";
         MemoryLimit = cfg.memoryLimit;
       };
