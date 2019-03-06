From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium (72): Add hardware video decoding using VAAPI
Date: Wed, 06 Mar 2019 19:57:35 +0000
Message-ID: <56973.rc263109743@nixpkgs.nixlore.dev>
In-Reply-To: <56973.patch.fb74cae28e5a@nixpkgs.nixlore.dev>
References: <56973@nixpkgs.nixlore.dev> <56973.patch.fb74cae28e5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56973#discussion_r263109743
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
> @@ -92,6 +93,9 @@ in stdenv.mkDerivation {
>    buildCommand = let
>      browserBinary = "${chromium.browser}/libexec/chromium/chromium";
>      getWrapperFlags = plugin: "$(< \"${plugin}/nix-support/wrapper-flags\")";
> +    libPath = stdenv.lib.makeLibraryPath (
> +      versionAtLeast version "72" && stdenv.lib.optional VAAPISupport libva

Can we have an assert that `VAAPISupport` is only allowed `true` when version is > 72 instead? It seems weird to let the user specify VAAPISupport and then ignore it everywhere by `&&` with a version check.
