From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] criterion: init at version 2.3.3
Date: Mon, 07 Oct 2019 17:13:37 +0000
Message-ID: <70609.rc332136375@nixpkgs.nixlore.dev>
In-Reply-To: <70609.rc332005758@nixpkgs.nixlore.dev>
References: <70609@nixpkgs.nixlore.dev> <70609.rc332005758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70609#discussion_r332136375
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boxfort/default.nix b/pkgs/development/libraries/boxfort/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +      pkg-config
> +      python3
> +      git
> +    ];
> +
> +  preConfigure = ''
> +    mkdir -p /usr/bin
> +    ln -s ${coreutils}/bin/env /usr/bin/env

you should use `patchShebang [<script>]`
