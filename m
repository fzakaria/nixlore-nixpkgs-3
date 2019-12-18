From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] public-inbox: init at 1.2.0
Date: Wed, 18 Dec 2019 11:05:39 +0000
Message-ID: <75799.rc359283688@nixpkgs.nixlore.dev>
In-Reply-To: <75799.rc358710759@nixpkgs.nixlore.dev>
References: <75799@nixpkgs.nixlore.dev> <75799.rc358710759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75799#discussion_r359283688
X-GitHub-Login: alyssais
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

It stopped building when I did that. I didn’t investigate much — I think it’s easier to leave as it is.
