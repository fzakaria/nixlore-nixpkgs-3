From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 0.99.5.2 -> 1.0.0
Date: Tue, 11 Jun 2019 22:31:18 +0000
Message-ID: <62990.rc292685488@nixpkgs.nixlore.dev>
In-Reply-To: <62990.patch.557c586f4e46@nixpkgs.nixlore.dev>
References: <62990@nixpkgs.nixlore.dev> <62990.patch.557c586f4e46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62990#discussion_r292685488
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/default.nix b/pkgs/servers/matrix-synapse/default.nix
> @@ -23,18 +23,22 @@ let
> [...]
>      # adds an entry point for the service
>      ./homeserver-script.patch
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace tests/http/__init__.py --replace '"openssl"' '"${openssl}/bin/openssl"'
> +  '';
> +

Could we add openssl to `checkInputs` instead, perhaps?
