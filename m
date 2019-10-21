From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Mon, 21 Oct 2019 12:42:32 +0000
Message-ID: <63720.c544496668@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-544496668
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some changes in ``nixos-configs`` are needed for 19.09

```patch
diff --git a/overlays/qemu/qemu/default.nix b/overlays/qemu/qemu/default.nix
index 96e6022..9ab5943 100644
--- a/overlays/qemu/qemu/default.nix
+++ b/overlays/qemu/qemu/default.nix
@@ -4,7 +4,7 @@ makeStaticLibraries, glibc, qemu, fetchFromGitHub }:
 let
   env2 = makeStaticLibraries stdenv;
   myglib = (glib.override { stdenv = env2; }).overrideAttrs (drv: {
-    mesonFlags = (drv.mesonFlags or []) ++ [ "--default-library both" ];
+    mesonFlags = (drv.mesonFlags or []) ++ [ "-Ddefault_library=both" ];
   });
   riscv_src = fetchFromGitHub {
     owner = "riscv";
diff --git a/qemu.nix b/qemu.nix
index 0488712..0a7ab81 100644
--- a/qemu.nix
+++ b/qemu.nix
@@ -35,7 +35,7 @@ in {
     nixpkgs = {
       overlays = [ (import ./overlays/qemu) ];
     };
-    boot.binfmtMiscRegistrations =
+    boot.binfmt.registrations =
       optionalAttrs cfg.arm { inherit arm; } //
       optionalAttrs cfg.aarch64 { inherit aarch64; } //
       optionalAttrs cfg.riscv64 { inherit riscv64; };
```
