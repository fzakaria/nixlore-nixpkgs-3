From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivial-builders: add writeShellScript and minor cleaning
Date: Tue, 07 May 2019 09:16:08 +0000
Message-ID: <61052.rc281542273@nixpkgs.nixlore.dev>
In-Reply-To: <61052.rc281539864@nixpkgs.nixlore.dev>
References: <61052@nixpkgs.nixlore.dev> <61052.rc281539864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61052#discussion_r281542273
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -132,12 +134,38 @@ rec {
> [...]
> +      text = ''
> +        #!${runtimeShell}
> +        ${text}
> +        '';
> +      checkPhase = ''
> +        ${stdenv.shell} -n $out
> +      '';
> +    };

Yes, Indeed, but I'm not sure what to do here. It's weird, that writeShellScriptBin exists but writeShellScript does not.
