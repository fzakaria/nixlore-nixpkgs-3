From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeWrapper: Fail loudly when misused
Date: Sun, 16 Apr 2017 07:28:38 +0000
Message-ID: <24944.rc111679733@nixpkgs.nixlore.dev>
In-Reply-To: <24944.rc111679664@nixpkgs.nixlore.dev>
References: <24944@nixpkgs.nixlore.dev> <24944.rc111679664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24944#discussion_r111679733
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/wrapper.nix b/pkgs/development/interpreters/python/wrapper.nix
> @@ -23,17 +23,29 @@ let
> [...]
> +      #
> +      # The "wrapped wrappers" will not function correctly, since they might
> +      # immediately set PYTHONHOME to be something else.
> +      srcstores=(${stdenv.lib.concatStringsSep " " paths})
> +      for srcstore in "''${srcstores[@]}"; do
> +        if [[ -d "$srcstore"/bin ]]; then
> +          find "$srcstore"/bin -type f -executable -print0 \
> +          | while read -d "" srcfile; do

The delimiter is probably ok, but I wonder why IFS is not unset here.
