From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivial-builders: add writeShellScript and minor cleaning
Date: Tue, 07 May 2019 09:10:19 +0000
Message-ID: <61052.rc281539864@nixpkgs.nixlore.dev>
In-Reply-To: <61052.patch.103ab24e947b@nixpkgs.nixlore.dev>
References: <61052@nixpkgs.nixlore.dev> <61052.patch.103ab24e947b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61052#discussion_r281539864
X-GitHub-Login: Mic92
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

There is also some overlap with nix writers: https://github.com/NixOS/nixpkgs/pull/49290

cc @Lassulus
