From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [backport] mopidy: fix, resolves #32234
Date: Mon, 05 Mar 2018 11:15:40 +0000
Message-ID: <36332.rc172155008@nixpkgs.nixlore.dev>
In-Reply-To: <36332.patch.bab85bb061d4@nixpkgs.nixlore.dev>
References: <36332@nixpkgs.nixlore.dev> <36332.patch.bab85bb061d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36332#discussion_r172155008
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mopidy.nix b/nixos/modules/services/audio/mopidy.nix
> @@ -4,17 +4,22 @@ with pkgs;
> [...]
> +    pathsToLink = [ "/${python.sitePackages}" ];
> +    buildInputs = [ makeWrapper ];
> +    postBuild = ''
> +      makeWrapper ${mopidy}/bin/mopidy $out/bin/mopidy \
> +        --prefix PYTHONPATH : $out/${python.sitePackages}
> +    '';
>    };
> -

What is the commit hash from master for this backport?
