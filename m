From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linux_*_hardened: refactor update script
Date: Mon, 11 May 2020 13:01:45 +0000
Message-ID: <86074.rc423021756@nixpkgs.nixlore.dev>
In-Reply-To: <86074.rc423013807@nixpkgs.nixlore.dev>
References: <86074@nixpkgs.nixlore.dev> <86074.rc423013807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86074#discussion_r423021756
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/hardened/update.py b/pkgs/os-specific/linux/kernel/hardened/update.py
> @@ -0,0 +1,277 @@
> [...]
> +    if filename_match:
> +        nix_version_expr = f"""
> +            with import {NIXPKGS_PATH} {{}};
> +            (callPackage {NIXPKGS_KERNEL_PATH / filename} {{}}).version
> +        """
> +        kernel_version = parse_version(
> +            run(
> +                "nix", "eval", "--impure", "--raw", "--expr", nix_version_expr,

Bleh, I think this might be a `nixFlakes` difference... I guess since `nix-command` is apparently going to be disabled by default in the next Nix release it might be better to use `nix-instantiate --eval`, but that doesn't have `--raw`. Could you try this diff and see if it works for you?
```diff
diff --git a/pkgs/os-specific/linux/kernel/hardened/update.py b/pkgs/os-specific/linux/kernel/hardened/update.py
index 3958c85fe20..d6443d2e751 100755
--- a/pkgs/os-specific/linux/kernel/hardened/update.py
+++ b/pkgs/os-specific/linux/kernel/hardened/update.py
@@ -184,11 +184,10 @@ for filename in os.listdir(NIXPKGS_KERNEL_PATH):
             with import {NIXPKGS_PATH} {{}};
             (callPackage {NIXPKGS_KERNEL_PATH / filename} {{}}).version
         """
-        kernel_version = parse_version(
-            run(
-                "nix", "eval", "--impure", "--raw", "--expr", nix_version_expr,
-            ).stdout
-        )
+        kernel_version_json = run(
+            "nix-instantiate", "--eval", "--json", "--expr", nix_version_expr,
+        ).stdout
+        kernel_version = parse_version(json.loads(kernel_version_json))
         if kernel_version < MIN_KERNEL_VERSION:
             continue
         kernel_key = major_kernel_version_key(kernel_version)
```
