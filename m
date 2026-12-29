From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/35] ssh-copy-id: add meta.mainProgram
Date: Tue, 29 Dec 2026 04:56:10 +0000
Message-ID: <608806.patch.7e723888ed25@nixpkgs.nixlore.dev>
In-Reply-To: <608806@nixpkgs.nixlore.dev>
References: <608806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608806/commits/7e723888ed256c4ee9d6d91dac874497f757ad44
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (DeepSeek V4.1 Flash)
---
 pkgs/by-name/ss/ssh-copy-id/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ss/ssh-copy-id/package.nix b/pkgs/by-name/ss/ssh-copy-id/package.nix
index 19e858424147..63194d2f34e8 100644
--- a/pkgs/by-name/ss/ssh-copy-id/package.nix
+++ b/pkgs/by-name/ss/ssh-copy-id/package.nix
@@ -15,6 +15,7 @@ runCommand "ssh-copy-id-${openssh.version}"
     meta = openssh.meta // {
       description = "Tool to copy SSH public keys to a remote machine";
       priority = (openssh.meta.priority or lib.meta.defaultPriority) - 1;
+      mainProgram = "ssh-copy-id";
     };
   }
   ''
