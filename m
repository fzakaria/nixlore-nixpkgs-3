From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] git-my: init at 1.1.2
Date: Mon, 21 Oct 2019 00:20:25 +0000
Message-ID: <71378.rc336807673@nixpkgs.nixlore.dev>
In-Reply-To: <71378.rc336790496@nixpkgs.nixlore.dev>
References: <71378@nixpkgs.nixlore.dev> <71378.rc336790496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71378#discussion_r336807673
X-GitHub-Login: bb010g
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

For these comments, I have the impression that Nix was moving away from `with` syntax from various conversations here? [The papercut thread discusses it masking the source of variables without evaulation](https://discourse.nixos.org/t/the-papercut-thread-post-your-small-annoyances-confusions-here/3100/6?u=bb010g), NixOS/nix#3042 dislikes it from a gradual typing perspective, and NixOS/nix#1361's discussion includes multiple people in favor of deprivation. I've been avoiding it in my new expressions since learning about it.

Are there places where it's more or less expected in Nixpkgs? (E.g. in a derivation's `meta` attribute vs. a new chunk of significant abstraction.)
