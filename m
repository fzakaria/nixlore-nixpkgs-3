From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Stdenv setup: Process dependencies before dependents
Date: Thu, 09 Nov 2017 10:40:16 +0000
Message-ID: <31414.rc149924803@nixpkgs.nixlore.dev>
In-Reply-To: <31414.patch.318997605cc5@nixpkgs.nixlore.dev>
References: <31414@nixpkgs.nixlore.dev> <31414.patch.318997605cc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31414#discussion_r149924803
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -310,20 +313,54 @@ findInputs() {
> [...]
> +    unset "inProgressStack[${#inProgressStack[@]} - 1]"
> +
> +    # Mark it completely done
> +    eval "$var"'+=("$pkg")'
> +}
> +
> +# Add package to the future PATH and run setup hooks
> +activatePackage() {

Who calls this function?
