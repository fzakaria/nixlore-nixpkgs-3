From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkShell: add builder
Date: Wed, 08 Nov 2017 15:57:09 +0000
Message-ID: <30975.rc149711206@nixpkgs.nixlore.dev>
In-Reply-To: <30975@nixpkgs.nixlore.dev>
References: <30975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30975#discussion_r149711206
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/shell-builder.nix b/pkgs/build-support/shell-builder.nix
> @@ -0,0 +1,45 @@
> [...]
> +# A special kind of derivation that is only meant to be consumed by the
> +# nix-shell.
> +{
> +  mergeInputs ? [], # a list of derivations whose inputs will be merged
> +  buildInputs ? [],
> +  nativeBuildInputs ? [],
> +  propagatedBuildInputs ? [],
> +  ...

You are missing `propagatedNativeBuildInputs` here (or not, and the others are not needed too?)
