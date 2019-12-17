From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] public-inbox: init at 1.2.0
Date: Tue, 17 Dec 2019 10:24:50 +0000
Message-ID: <75799.rc358710759@nixpkgs.nixlore.dev>
In-Reply-To: <75799.patch.38169407afbd@nixpkgs.nixlore.dev>
References: <75799@nixpkgs.nixlore.dev> <75799.patch.38169407afbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75799#discussion_r358710759
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/public-inbox/default.nix b/pkgs/servers/mail/public-inbox/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +  installTargets = [ "install" ];
> +  postInstall = ''
> +    for prog in $out/bin/*; do
> +        wrapProgram $prog --prefix PATH : ${lib.makeBinPath [ git ]}
> +    done
> +
> +    mv sa_config $sa_config

Maybe use `moveToOutput` for consistency
