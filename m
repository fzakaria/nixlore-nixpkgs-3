From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build 32-bit json-glib on machine with large XFS filesystem
Date: Sat, 07 Sep 2019 20:28:11 +0000
Message-ID: <68241.c529144439@nixpkgs.nixlore.dev>
In-Reply-To: <68241@nixpkgs.nixlore.dev>
References: <68241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68241#issuecomment-529144439
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does the fix suggested in the issue work? Something like the following:

```patch
--- a/pkgs/development/tools/build-managers/ninja/default.nix
+++ b/pkgs/development/tools/build-managers/ninja/default.nix
@@ -49,6 +49,13 @@
 
   setupHook = ./setup-hook.sh;
 
+  # fix builds on x86_32 with LFS
+  # https://github.com/NixOS/nixpkgs/issues/68241
+  NIX_CFLAGS_COMPILE = optionals (stdenv.hostPlatform.system == "i686-linux") [
+    "-D_LARGEFILE_SOURCE"
+    "-D_FILE_OFFSET_BITS=64"
+  ];
+
   meta = {
     description = "Small build system with a focus on speed";
     longDescription = ''
```
