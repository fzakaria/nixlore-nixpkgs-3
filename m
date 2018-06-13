From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drawpile: init at 2.0.10
Date: Wed, 13 Jun 2018 13:31:39 +0000
Message-ID: <41920.rc195081866@nixpkgs.nixlore.dev>
In-Reply-To: <41920.patch.62a2574eb306@nixpkgs.nixlore.dev>
References: <41920@nixpkgs.nixlore.dev> <41920.patch.62a2574eb306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41920#discussion_r195081866
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/drawpile/default.nix b/pkgs/applications/graphics/drawpile/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    giflib # gif animation export support
> +    miniupnpc # automatic port forwarding
> +    kdnssd # local server discovery with Zeroconf
> +  ];
> +  configurePhase = "cmake -DCMAKE_INSTALL_PREFIX=$out .";
> +
> +  meta = with stdenv.lib; {
> +    description = "A Free software collaborative drawing program that allows multiple users to sketch on the same canvas simultaneously";

The licence already says it's a free software:
`'s/Free software //'`
