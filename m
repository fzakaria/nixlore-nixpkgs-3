From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxHeaders: 4.19.16 -> 5.5
Date: Tue, 11 Feb 2020 01:13:29 +0000
Message-ID: <78994.c584437442@nixpkgs.nixlore.dev>
In-Reply-To: <78994@nixpkgs.nixlore.dev>
References: <78994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78994#issuecomment-584437442
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the problem is that rsync is now being required by an earlier stage during stdenv bootstrap. `linuxHeaders` is produced at stage2, so stage2 must be able to build `rsync` and its `popt` dependency.

Starting from stage3 onwards there's a hook that updates outdated `config.guess` files, which matches the error message from `popt`'s configuration failure. Taking this hook and trivially applying it to stage2 is sufficient for me to `nix-build -A hello` on `aarch64-linux`. I also tested armv7l-linux, it was able to produce a linux headers 5.5, but glibc is currently broken so I couldn't build a full stdenv.

```diff
diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index 60c0730dce1..cf8705bd891 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -255,6 +255,10 @@ in
         libc = getLibc self;
       };
     };
+    extraNativeBuildInputs = [ prevStage.patchelf ] ++
+      # Many tarballs come with obsolete config.sub/config.guess that don't recognize aarch64.
+      lib.optional (!localSystem.isx86 || localSystem.libc == "musl")
+                   prevStage.updateAutotoolsGnuConfigScriptsHook;
   })
```

(diff generated after cherry-picking onto master @ 6932a75d9c48c4587a340ceb384d83e87709d189)
