From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Wed, 29 Nov 2017 22:32:02 +0000
Message-ID: <31150.rc153935344@nixpkgs.nixlore.dev>
In-Reply-To: <31150.patch.cd0f35933151@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.patch.cd0f35933151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r153935344
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/rust-utils.nix b/pkgs/build-support/rust/rust-utils.nix
> @@ -0,0 +1,373 @@
> [...]
> +      echo "${crateBin}" | sed -n 1'p' | tr ',' '\n' | while read BIN; do
> +         if [ ! -z "$BIN" ]; then
> +           build_bin $BIN
> +         fi
> +      done
> +      if [[ (-z "${crateBin}") && (-e src/main.rs) ]]; then
> +         build_bin ${crateName} src/main.rs
> +      fi

Cargo will also build any file in `bin/*.rs` as executable. The following code will enable that:

```diff
diff --git a/pkgs/build-support/rust/rust-utils.nix b/pkgs/build-support/rust/rust-utils.nix
index 0e9458bab11..5070186f07c 100644
--- a/pkgs/build-support/rust/rust-utils.nix
+++ b/pkgs/build-support/rust/rust-utils.nix
@@ -257,9 +257,14 @@ let buildCrate = { crateName, crateVersion, crateAuthors, buildDependencies,
            build_bin $BIN
          fi
       done
-      if [[ (-z "${crateBin}") && (-e src/main.rs) ]]; then
-         build_bin ${crateName} src/main.rs
-      fi
+      ${lib.optionalString (crateBin == "") ''
+        if [[ -e src/main.rs ]]; then
+          build_bin ${crateName} src/main.rs
+        fi
+        for i in src/bin/*.rs; do
+          build_bin "$(basename $i .rs)" "$i"
+        done
+      ''}
       # Remove object files to avoid "wrong ELF type"
       find target -type f -name "*.o" -print0 | xargs -0 rm -f
       runHook postBuild
```

tested with [ofborg](https://github.com/grahamc/ofborg)
