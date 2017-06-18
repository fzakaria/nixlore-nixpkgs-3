From: "Dridus" <Dridus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] Get rid of gcc-cross-wrapper
Date: Sun, 18 Jun 2017 18:51:13 +0000
Message-ID: <26007.rc122598265@nixpkgs.nixlore.dev>
In-Reply-To: <26007.rc122595504@nixpkgs.nixlore.dev>
References: <26007@nixpkgs.nixlore.dev> <26007.rc122595504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26007#discussion_r122598265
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

sorry, should have added context... it's true that in the build chain it'll be okay because all nix-controlled bash versions default to 4.4, but when using nix-shell it'll by default use the system bash, which on at least macOS 10.11 is 3.2. I can work around it with NIX_BUILD_SHELL=, but it makes for pretty awkward use of nix-shell when using the cross env.
