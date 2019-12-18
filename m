From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] public-inbox: init at 1.2.0
Date: Wed, 18 Dec 2019 11:09:26 +0000
Message-ID: <75799.rc359285509@nixpkgs.nixlore.dev>
In-Reply-To: <75799.rc358710759@nixpkgs.nixlore.dev>
References: <75799@nixpkgs.nixlore.dev> <75799.rc358710759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75799#discussion_r359285509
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

yeah I've had trouble with moveToOutput too. Nevermind
