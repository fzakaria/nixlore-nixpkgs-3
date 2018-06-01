From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos/slurm: Add man pages to wrapedSlurm
Date: Fri, 01 Jun 2018 22:46:46 +0000
Message-ID: <41377.patch.b7e91f096a46@nixpkgs.nixlore.dev>
In-Reply-To: <41377@nixpkgs.nixlore.dev>
References: <41377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41377/commits/b7e91f096a46c5e3d3b699ff54bbb1b0bcd5e847
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixos module adds a new derivation to
systemPackages to make sure that the binaries
get the generated config file. This derivation
did not contain the man pages so far.
Activating the module now makes the man pages
available in the system environment.
---
 nixos/modules/services/computing/slurm/slurm.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/computing/slurm/slurm.nix b/nixos/modules/services/computing/slurm/slurm.nix
index 82cf429936ea..02c0aabe0a74 100644
--- a/nixos/modules/services/computing/slurm/slurm.nix
+++ b/nixos/modules/services/computing/slurm/slurm.nix
@@ -204,6 +204,9 @@ in
           EOT
             chmod +x "$wrappername"
           done
+
+          mkdir -p $out/share
+          ln -s ${getBin cfg.package}/share/man $out/share/man
         '';
       };
 
