From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Expose nixos-tools (nixos-{generate-config, install, option, rebuild}) into nixpkgs
Date: Tue, 09 Aug 2016 17:22:10 +0000
Message-ID: <17616.c238625407@nixpkgs.nixlore.dev>
In-Reply-To: <17616@nixpkgs.nixlore.dev>
References: <17616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17616#issuecomment-238625407
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra,

Would you entertain this?

``` diff
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d7ea90d..81d4461 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17182,6 +17182,15 @@ in

   nixos-container = callPackage ../tools/virtualization/nixos-container { };

+  nixos-default-config = import ../../nixos { inherit system; configuration = { }; };
+
+  inherit (nixos-default-config.config.system.build)
+    nixos-generate-config
+    nixos-install
+    nixos-rebuild;
+
+  nixos-manpages = nixos-default-config.config.system.build.manual.manpages;
+
   norwester-font = callPackage ../data/fonts/norwester  {};

   nut = callPackage ../applications/misc/nut { };
```
