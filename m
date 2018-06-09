From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv.cc: use libc++ as default c++ standard library on darwin
Date: Sat, 09 Jun 2018 06:08:34 +0000
Message-ID: <41589.c395943309@nixpkgs.nixlore.dev>
In-Reply-To: <41589@nixpkgs.nixlore.dev>
References: <41589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41589#issuecomment-395943309
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested it a bit more and I'm really confused:

```
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1b7800301fd..058f9d54158 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6067,7 +6067,7 @@ with pkgs;
     inherit (darwin) cctools;
   };

-  clang = llvmPackages.clang;
+  clang = null;

   clang-sierraHack = clang.override {
     name = "clang-wrapper-with-reexport-hack";
@@ -6082,7 +6082,7 @@ with pkgs;
   };

   clang_6  = llvmPackages_6.clang;
-  clang_5  = llvmPackages_5.clang;
+  clang_5  = null;
   clang_4  = llvmPackages_4.clang;
   clang_39 = llvmPackages_39.clang;
   clang_38 = llvmPackages_38.clang;
```

```
$ nix-env --max-jobs 4 --cores 4 --file . --profile /nix/var/nix/profiles/per-user/uri/uri-bazel-nix -iA clang_5 --show-trace
error: expression does not evaluate to a derivation (or a set or list of those)
$ nix-env --max-jobs 4 --cores 4 --file . --profile /nix/var/nix/profiles/per-user/uri/uri-bazel-nix -iA clang --show-trace
replacing old 'clang-wrapper-5.0.2'
installing 'clang-wrapper-5.0.2'
...
```

so what is `-iA clang` installing?
