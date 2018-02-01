From: "Raitis" <veinbahs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform: add the version component to terraform provider paths
Date: Thu, 01 Feb 2018 15:23:53 +0000
Message-ID: <34497.patch.5ed1b73cf219@nixpkgs.nixlore.dev>
In-Reply-To: <34497@nixpkgs.nixlore.dev>
References: <34497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34497/commits/5ed1b73cf219f675bc7c86471dfe22cd80e20513
X-GitHub-Login: siers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Terraform checks the provider versions, but this breaks if the versions
are not provided, as they can be, if the plugins are provided by nix.
---
 .../networking/cluster/terraform/providers/default.nix        | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/networking/cluster/terraform/providers/default.nix b/pkgs/applications/networking/cluster/terraform/providers/default.nix
index 72da1dd77d57..40117b458550 100644
--- a/pkgs/applications/networking/cluster/terraform/providers/default.nix
+++ b/pkgs/applications/networking/cluster/terraform/providers/default.nix
@@ -11,6 +11,10 @@ let
         inherit owner repo sha256;
         rev = "v${version}";
       };
+
+      # Terraform allow checking the provider versions, but this breaks
+      # if the versions are not provided via file paths.
+      postBuild = "mv go/bin/${repo}{,_v${version}}";
     };
 
   maybeDrv = name: data:
