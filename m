From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: Add --disable-pie if isStatic && isAarch64
Date: Fri, 01 Jan 2027 05:18:42 +0000
Message-ID: <500039.rc5114830951@nixpkgs.nixlore.dev>
In-Reply-To: <500039.rc2936628560@nixpkgs.nixlore.dev>
References: <500039@nixpkgs.nixlore.dev> <500039.rc2936628560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500039#discussion_r5114830951
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101051842.Oxo0yODaqN439mK7SmETDgSYDUR14Z0Vv-Sbt4yIAMQ@z>

> diff --git a/pkgs/by-name/qe/qemu/package.nix b/pkgs/by-name/qe/qemu/package.nix
> @@ -333,7 +333,9 @@ stdenv.mkDerivation (finalAttrs: {
>    ++ lib.optional (!pluginsSupport) "--disable-plugins"
>    ++ lib.optional (!enableBlobs) "--disable-install-blobs"
>    ++ lib.optional userOnly "--disable-system"
> -  ++ lib.optional stdenv.hostPlatform.isStatic "--static";
> +  ++ lib.optional stdenv.hostPlatform.isStatic "--static"
> +  # See: https://github.com/NixOS/nixpkgs/issues/464805
> +  ++ lib.optional (stdenv.hostPlatform.isStatic && stdenv.hostPlatform.isAarch64) "--disable-pie";

This should work:

```diff
diff --git a/pkgs/by-name/qe/qemu/package.nix b/pkgs/by-name/qe/qemu/package.nix
index be5822e4ef36..61b31b7225e2 100644
--- a/pkgs/by-name/qe/qemu/package.nix
+++ b/pkgs/by-name/qe/qemu/package.nix
@@ -310,6 +310,10 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "'../VERSION'" "'../QEMU_VERSION'"
     substituteInPlace python/qemu/machine/machine.py \
       --replace-fail /var/tmp "$TMPDIR"
+
+    if [[ ! "$NIX_HARDENING_ENABLE" =~ " pie " ]]; then
+      configureFlagsArray+=(--disable-pie)
+    fi
   '';
 
   configureFlags = [

```

I did a similar workaround for go a while ago: https://github.com/NixOS/nixpkgs/commit/421acf1022541abcbc167c17a38b4cf2e9bd26e3
