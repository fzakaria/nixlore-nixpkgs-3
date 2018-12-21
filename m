From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsync: Enable the --ignore-case patch
Date: Fri, 21 Dec 2018 19:09:08 +0000
Message-ID: <52630.rc243667494@nixpkgs.nixlore.dev>
In-Reply-To: <52630.rc243658323@nixpkgs.nixlore.dev>
References: <52630@nixpkgs.nixlore.dev> <52630.rc243658323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52630#discussion_r243667494
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/rsync/default.nix b/pkgs/applications/networking/sync/rsync/default.nix
> @@ -15,8 +16,9 @@ stdenv.mkDerivation rec {
>  
>    patchesSrc = base.upstreamPatchTarball;
>  
> -  srcs = [mainSrc] ++ stdenv.lib.optional enableCopyDevicesPatch patchesSrc;
> -  patches = stdenv.lib.optional enableCopyDevicesPatch "./patches/copy-devices.diff";
> +  srcs = [mainSrc patchesSrc];
> +  patches = stdenv.lib.optional enableCopyDevicesPatch "./patches/copy-devices.diff"
> +    ++ stdenv.lib.optional enableIgnoreCasePatch "./patches/ignore-case.diff";

...but I skimmed the code, and I didn't see anything questionable. Here: http://ix.io/1wwQ
