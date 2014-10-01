From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustcMaster: Fix test_override_env and enable tests
Date: Wed, 01 Oct 2014 01:29:44 +0000
Message-ID: <4339.c57407776@nixpkgs.nixlore.dev>
In-Reply-To: <4339@nixpkgs.nixlore.dev>
References: <4339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4339#issuecomment-57407776
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Fuuzetsu  Thanks, I didn't know about that. That explains why the test worked when I compiled and ran it outside a Nix build.

However, /usr/bin/env seems to be available only on a full NixOS environment, not during chrooted Nix builds.

If I apply this patch:

``` patch
diff --git a/pkgs/development/compilers/rustc/head.nix b/pkgs/development/compilers/rustc/head.nix
index d3f6807..b5bc3ae 100644
--- a/pkgs/development/compilers/rustc/head.nix
+++ b/pkgs/development/compilers/rustc/head.nix
@@ -60,6 +60,11 @@ in stdenv.mkDerivation {
     '' else "");
   };

+  preConfigure = ''
+    ls /usr/bin
+    false
+  '';
+
   configureFlags = [ "--enable-local-rust" "--local-rust-root=$snapshot" ];

   # The compiler requires cc, so we patch the source to tell it where to find it
```

... then this is the result:

```
(...)
configuring
ls: cannot access /usr/bin: No such file or directory
```

This is why the test consistently fails during Nix builds, but when I pass down PATH to the sub-process it consistently works.

I am going to update the upstream patch description and code comment to better reflect your added information. Here in nixpkgs you can merge this as-is, or if you prefer I will also update the patch description and code comment.
