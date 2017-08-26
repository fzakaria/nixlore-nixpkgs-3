From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] riot-web: init at 0.12.2
Date: Sat, 26 Aug 2017 12:47:01 +0000
Message-ID: <28585.rc135388315@nixpkgs.nixlore.dev>
In-Reply-To: <28585.patch.1647147cf30f@nixpkgs.nixlore.dev>
References: <28585@nixpkgs.nixlore.dev> <28585.patch.1647147cf30f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28585#discussion_r135388315
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/riot/riot-web.nix b/pkgs/applications/networking/instant-messengers/riot/riot-web.nix
> @@ -0,0 +1,24 @@
> [...]
> +    mkdir -p $out/
> +    cp -R . $out/
> +  '';
> +
> +  meta = {
> +    description = "A glossy Matrix collaboration client for the web";
> +    homepage = http://riot.im/;
> +    maintainers = with stdenv.lib.maintainers; [ bachp ];

Since it is an io-only task, can you set `hydraPlatforms = [];` to skip building on hydra?
