From: "Christian Theune" <ct@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] Fix image building by enabling an explicit location.
Date: Mon, 09 May 2016 09:36:53 +0000
Message-ID: <15317.patch.ba448b91b7f7@nixpkgs.nixlore.dev>
In-Reply-To: <15317@nixpkgs.nixlore.dev>
References: <15317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15317/commits/ba448b91b7f7ce02e6c2654686210fa7f537f7bd
X-GitHub-Login: zagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/flyingcircus/imaging/vm.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/flyingcircus/imaging/vm.nix b/nixos/modules/flyingcircus/imaging/vm.nix
index 686a20b18add..f5215837f629 100644
--- a/nixos/modules/flyingcircus/imaging/vm.nix
+++ b/nixos/modules/flyingcircus/imaging/vm.nix
@@ -8,6 +8,9 @@ with lib;
       <nixpkgs/nixos/modules/profiles/clone-config.nix>
   ];
 
+  # We'll provision our images with settings from our DEV environment
+  # until we find something better.
+  flyingcircus.enc.parameters.location = "dev";
 
   # Providing the expected device-indepentend symlink wasn't easily possible,
   # so we just start with the fixed known environment here.
