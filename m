From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] nixos/wrappers: adopt
Date: Mon, 21 Dec 2026 11:50:26 +0000
Message-ID: <605470.patch.a4b904b8d8e6@nixpkgs.nixlore.dev>
In-Reply-To: <605470@nixpkgs.nixlore.dev>
References: <605470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605470/commits/a4b904b8d8e62de8fb0e8cd9c0dcea2353d0c1db
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221115026.lvSC6nvkeRf_zZOK_8WBzVgEi4AsSYYexAjxHX0lBMY@z>

Includes a ci/OWNERS entry as module maintainership
does not create pings on changes to the C sources
of wrappers. I hate wrappers, they need to be removed,
but currently they are necessary and I probably
have the most domain knowledge here.
---
 ci/OWNERS                                   | 1 +
 nixos/modules/security/wrappers/default.nix | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/ci/OWNERS b/ci/OWNERS
index 5f7ef2d88cac..c59eb6762c7a 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -119,6 +119,7 @@ nixos/modules/installer/tools/nix-fallback-paths.nix  @Artturin @Ericson2314 @lo
 /nixos/modules/misc/ids.nix                           @R-VdP
 /nixos/modules/system/activation/bootspec.nix         @grahamc @cole-h @raitobezarius
 /nixos/modules/system/activation/bootspec.cue         @grahamc @cole-h @raitobezarius
+/nixos/modules/security/wrappers                      @GrimmTheShrimp
 
 # NixOS Render Docs
 /pkgs/by-name/ni/nixos-render-docs @GetPsyched @hsjobeki
diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
index 7d1c24674d09..01fbbb3dd125 100644
--- a/nixos/modules/security/wrappers/default.nix
+++ b/nixos/modules/security/wrappers/default.nix
@@ -181,6 +181,8 @@ in
     (lib.mkRemovedOptionModule [ "security" "setuidPrograms" ] "Use security.wrappers instead")
   ];
 
+  meta.maintainers = with lib.maintainers; [ grimmauld ];
+
   ###### interface
 
   options = {
