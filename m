From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pounce: init at 1.0p1
Date: Fri, 06 Dec 2019 19:08:52 +0000
Message-ID: <74912.rc354986388@nixpkgs.nixlore.dev>
In-Reply-To: <74912.rc353247537@nixpkgs.nixlore.dev>
References: <74912@nixpkgs.nixlore.dev> <74912.rc353247537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74912#discussion_r354986388
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pounce/default.nix b/pkgs/servers/pounce/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +      url = https://code.causal.agency/june/pounce/commit/973f19b4fe73ef956fbb4eeaf963bbb83c926203.patch;
> +      sha256 = "1w4rhwqfcakzb9a6afq788rrsypay0rw75bjk2f3l66spjb7v3ps";
> +    })
> +  ];
> +
> +  buildInputs = [ libressl ];
> +
> +  configurePhase = "ln -s Linux.mk config.mk";

Then I'd suggest currently disable other platforms then Linux.
