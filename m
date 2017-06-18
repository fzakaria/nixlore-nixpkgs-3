From: "Dridus" <Dridus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] Get rid of gcc-cross-wrapper
Date: Sun, 18 Jun 2017 19:02:07 +0000
Message-ID: <26007.rc122598502@nixpkgs.nixlore.dev>
In-Reply-To: <26007.rc122595504@nixpkgs.nixlore.dev>
References: <26007@nixpkgs.nixlore.dev> <26007.rc122595504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26007#discussion_r122598502
X-GitHub-Login: Dridus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -5,44 +5,109 @@
> [...]
> +      cat << 'EOF' >> $out
> +        for CMD in ar as nm objcopy ranlib strip strings size ld
> +        do
> +          # which is not part of stdenv, but compgen will do for now
> +          if
> +            PATH=$_PATH type -p ${prefix}$CMD > /dev/null
> +          then
> +            export ''${CMD^^}=${prefix}''${CMD};

this is in the setup hook for the wrapper, not the wrapper proper. I imagine it wouldn't use the shebang anyway since it should be sourced into the enclosing shell environment? in any case, it's running in bash-3.2 on darwin
