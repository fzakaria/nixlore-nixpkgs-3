From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: Force "dev" output in case of static builds
Date: Tue, 12 Aug 2025 04:27:58 +0000
Message-ID: <83793.c3177654058@nixpkgs.nixlore.dev>
In-Reply-To: <83793@nixpkgs.nixlore.dev>
References: <83793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83793#issuecomment-3177654058
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ported that PR to the current nixpkgs version, but it fails even for basic static builds on the `linux-headers` static build, e.g.

```
error: builder for
'/nix/store/cjfbmalylvsxy1c8hyp2sifsl2srbbiv-linux-headers-static-6.12.7.drv'
failed to produce output path for output 'out' at
'/nix/store/cjfbmalylvsxy1c8hyp2sifsl2srbbiv-linux-headers-static-6.12.7.drv.chroot/root/nix/store/yz3s2821dwll16b7jcg2sv4gymyl6yl0-linux-headers-static-6.12.7'
```

Here is my patch. For the sake of simplicity, I added this into the makeStaticLibraries adapter, but this can easily be turned into a separate adapter if that makes sense. Either way, the main problem is that this fails early on the `linux-headers` static build:

```diff
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -170,6 +170,8 @@ rec {
         args:
         {
           dontDisableStatic = true;
+          # Force a "dev" output for static builds to avoid unwanted build-time noise in "out" in case there are `propagatedBuildInputs`.
+          outputs = if args ? outputs then args.outputs ++ lib.optional (!(lib.any (x: x=="dev") args.outputs)) "dev" else [ "out" "dev" ];
         }
         // lib.optionalAttrs (!(args.dontAddStaticConfigureFlags or false)) {
           configureFlags = (args.configureFlags or [ ]) ++ [
```
