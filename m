From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-slim: init at 1.26.1
Date: Fri, 13 Dec 2019 06:44:59 +0000
Message-ID: <75564.rc357504752@nixpkgs.nixlore.dev>
In-Reply-To: <75564.rc357434033@nixpkgs.nixlore.dev>
References: <75564@nixpkgs.nixlore.dev> <75564.rc357434033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75564#discussion_r357504752
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/docker-slim/default.nix b/pkgs/tools/misc/docker-slim/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  modSha256 = "05sayqbr65x98bx61ma6xnkvcsbr9g1lsviazc4szzqdizfck8yr";
> +
> +  meta = with stdenv.lib; {
> +    description = "Minify and secure Docker containers";
> +    homepage = "https://github.com/docker-slim/docker-slim";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ filalex77 ];
> +    platforms = docker.meta.platforms;

It takes images by name, so I assume it asks Docker for them.
