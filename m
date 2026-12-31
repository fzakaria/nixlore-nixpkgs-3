From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: 10.9 -> 10.10
Date: Thu, 31 Dec 2026 09:03:31 +0000
Message-ID: <597062.rc5107680443@nixpkgs.nixlore.dev>
In-Reply-To: <597062.rc5092143445@nixpkgs.nixlore.dev>
References: <597062@nixpkgs.nixlore.dev> <597062.rc5092143445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597062#discussion_r5107680443
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sage/sage-src.nix b/pkgs/by-name/sa/sage/sage-src.nix
> @@ -97,29 +90,9 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    (fetchpatch2 {
> -      name = "relax-svd-doctest-tolerance.patch";
> -      url = "https://github.com/sagemath/sage/commit/8f7b7299c985f74179555b2c7a0dad8a741bf879.patch?full_index=1";
> -      hash = "sha256-9o0t5n3oWt/NmQTRlDsad5g8g7FhSYpAV62BMvY+w2Q=";
> -    })
> +    # https://github.com/sagemath/sage/issues/32187
> +    # https://github.com/sagemath/sage/issues/37248
> +    ./patches/bad-perm_gps-tests.patch

I think this more focused patch works to skip the bad tests:
```
diff --git a/src/sage/groups/perm_gps/partn_ref/data_structures.pyx b/src/sage/groups/perm_gps/partn_ref/data_structures.pyx
index 6ce3185f883..adfeee58888 100644
--- a/src/sage/groups/perm_gps/partn_ref/data_structures.pyx
+++ b/src/sage/groups/perm_gps/partn_ref/data_structures.pyx
@@ -1337,7 +1337,7 @@ def SC_test_list_perms(list L, int n, int limit, bint gap, bint limit_complain,
         ....:         shuffle(perm)
         ....:         perms.append(perm)
         ....:     SC_test_list_perms(perms, n, limit, gap, 0, contains)
-        sage: for n in range(4,9):              # long time
+        sage: for n in range(4,9):              # known bug (see :issue:`32187`), not tested
         ....:     test_stab_chain_fns_4(n, 1, 1, 0)
         ....:     test_stab_chain_fns_4(n, 2, 1, 0)
         ....:     test_stab_chain_fns_4(n, 2, 1, 0)
@@ -1349,7 +1349,7 @@ def SC_test_list_perms(list L, int n, int limit, bint gap, bint limit_complain,
         ....:     for j in range(6):
         ....:         test_stab_chain_fns_4(n, 2, 0, 1)
         ....:     test_stab_chain_fns_4(n, 3, 0, 1)
-        sage: for n in range(4,8):              # long time
+        sage: for n in range(4,8):              # known bug (see :issue:`32187`), not tested
         ....:     test_stab_chain_fns_4(n, 1, 1, 1)
         ....:     test_stab_chain_fns_4(n, 2, 1, 1)
         ....:     test_stab_chain_fns_4(n, 2, 1, 1)
```
