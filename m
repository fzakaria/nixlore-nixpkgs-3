From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] git-my: init at 1.1.2
Date: Mon, 21 Oct 2019 00:42:24 +0000
Message-ID: <71378.rc336809046@nixpkgs.nixlore.dev>
In-Reply-To: <71378.rc336790496@nixpkgs.nixlore.dev>
References: <71378@nixpkgs.nixlore.dev> <71378.rc336790496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71378#discussion_r336809046
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-my/default.nix b/pkgs/applications/version-management/git-and-tools/git-my/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    install -Dm755 -t "$out"/bin ./git-my
> +  '';
> +
> +  meta = let inherit (stdenv) lib; in {

@bb010g It's likely because probably 90% of the expressions for packages in nixpkgs look like this.
For more complicated code you should wary of https://discourse.nixos.org/t/the-papercut-thread-post-your-small-annoyances-confusions-here/3100/6?u=bb010g. This is isolated to `meta` so it's fine.
