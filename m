From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Tue, 14 Feb 2017 09:04:56 +0000
Message-ID: <16654.rc100985647@nixpkgs.nixlore.dev>
In-Reply-To: <16654.patch.69794e333a41@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev> <16654.patch.69794e333a41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#discussion_r100985647
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
> @@ -8,21 +8,24 @@ let
> [...]
> -      mkdir -p $out/bin
> -      ${lib.concatMapStrings mkWrapper programs}
> -    '';
> -  };
> +  mkWrapper = { program, source ? null, ...}:
> +    let buildWrapper = ''
> +          parentWrapperDir=$(dirname ${wrapperDir})
> +          gcc -Wall -O2 -DSOURCE_PROG=\"${source}\" -DWRAPPER_DIR=\"$parentWrapperDir\" \

The hardening stuff is added already in the cc-wrapper, no need to specify by hand, you just might want to `export hardeningEnable=pie` to add `-pie` if that doesn't break stuff.
