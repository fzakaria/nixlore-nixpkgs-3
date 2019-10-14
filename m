From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do I access SELinux Python bindings?
Date: Mon, 14 Oct 2019 18:48:30 +0000
Message-ID: <70980.c541853488@nixpkgs.nixlore.dev>
In-Reply-To: <70980@nixpkgs.nixlore.dev>
References: <70980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70980#issuecomment-541853488
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libselinux` build Python 2 bindings by default for some reason. We should probably add something like
```patch
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2537,6 +2537,11 @@ in {
 
   latexcodec = callPackage ../development/python-modules/latexcodec {};
 
+  libselinux = (toPythonModule (pkgs.libselinux.override {
+    enablePython = true;
+    inherit python;
+  })).py;
+
   libsexy = callPackage ../development/python-modules/libsexy {
     inherit (pkgs) libsexy pkgconfig;
   };
```
so that users can use `nix-shell -p python3 python3.pkgs.libselinux --run "python3 -c 'import selinux; print(selinux)'"`.

I am not sure how to make it work with `buildEnv`, though, so `nix-shell -E '(with import <nixpkgs> {}; python3.withPackages (pp: [ pp.libselinux ]))' --run "python3 -c 'import selinux; print(selinux)'"`  will still fail.
