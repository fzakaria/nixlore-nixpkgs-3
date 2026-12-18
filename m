From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services/ttys/getty: console-getty.service fails to start in an Incus container by default
Date: Fri, 18 Dec 2026 20:18:46 +0000
Message-ID: <590710.c7852235145@nixpkgs.nixlore.dev>
In-Reply-To: <590710@nixpkgs.nixlore.dev>
References: <590710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590710#issuecomment-7852235145
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My bad, you are 100% correct, the generator fixes this.
Due to conditional module imports not being a thing I'm duplicating some of the code of lxc-container.nix, and I seem to have never included the generator.
The reasons are twofold, one being the embarrassing "it didn't look important" which is definitely my fault (though a comment as to what it does at the location might help).

The second is that adding the generator in some place, and then also importing lxc-container.nix leads to a build time error when nixpkgs starts building the symlinks.
While I admit that mine is probably an edge-case, with conditional import not being a thing, it might be useful to include a patch along the following lines:
```patch
 From 9569dc98e8bd9394a6f5196ec71cce2772593ef2 Mon Sep 17 00:00:00 2001
From: benaryorg ***@***.***>
Date: Fri, 18 Dec 2026 16:49:57 +0000
Subject: [PATCH] nixos/systemd: systemd.packages are unique

This prevents a build failure if a package providing generators was added twice.

Signed-off-by: benaryorg ***@***.***>
---
  nixos/modules/system/boot/systemd.nix | 1 +
  1 file changed, 1 insertion(+)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index e733a6ec5cade52a3fc95041cce8537aa37733ee..2e3cf52db57388defb801fc411d36562f01f0434 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -309,6 +309,7 @@ in
      packages = mkOption {
        default = [ ];
        type = types.listOf types.package;
+      apply = lib.unique;
        example = literalExpression "[ pkgs.systemd-cryptsetup-generator ]";
        description = "Packages providing systemd units and hooks.";
      };
-- 
2.56.1
```
Anyway, thanks for pointing me at the solution even though it was entirely my fault <3
Closing this.
