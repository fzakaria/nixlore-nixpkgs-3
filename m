From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findutils: 4.6.0 -> 4.7.0
Date: Sat, 31 Aug 2019 08:29:41 +0000
Message-ID: <67753.rc319716431@nixpkgs.nixlore.dev>
In-Reply-To: <67753.patch.1b31295e1b2e@nixpkgs.nixlore.dev>
References: <67753@nixpkgs.nixlore.dev> <67753.patch.1b31295e1b2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67753#discussion_r319716431
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/findutils/default.nix b/pkgs/tools/misc/findutils/default.nix
> @@ -3,20 +3,15 @@
>  }:
>  
>  stdenv.mkDerivation rec {
> -  name = "findutils-4.6.0";
> +  name = "findutils-4.7.0";

Switch to pname and version.
```
 stdenv.mkDerivation rec {
-  name = "findutils-4.6.0";
+  pname = "findutils";
+  version = "4.7.0";

   src = fetchurl {
-    url = "mirror://gnu/findutils/${name}.tar.gz";
-    sha256 = "178nn4dl7wbcw499czikirnkniwnx36argdnqgz4ik9i6zvwkm6y";
-  };
+    url = "mirror://gnu/findutils/${pname}-${version}.tar.xz";
+    sha256 = "16kqz9yz98dasmj70jwf5py7jk558w96w0vgp3zf9xsqk3gzpzn5";
+   };
```
