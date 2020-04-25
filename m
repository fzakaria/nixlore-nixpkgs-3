From: "dreamer" <dreamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dosbox-staging: init at v0.75.0
Date: Sat, 25 Apr 2020 21:49:50 +0000
Message-ID: <85744.rc415151449@nixpkgs.nixlore.dev>
In-Reply-To: <85744.rc415126721@nixpkgs.nixlore.dev>
References: <85744@nixpkgs.nixlore.dev> <85744.rc415126721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85744#discussion_r415151449
X-GitHub-Login: dreamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/dosbox-staging/default.nix b/pkgs/misc/emulators/dosbox-staging/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A modernized DOS emulator";
> +    homepage = "https://github.com/dreamer/dosbox-staging";
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [ joshuafern ];
> +    platforms = platforms.unix;

> In my vision for this derivation, `dosbox-staging` is the canonical command to invoke dosbox-staging and `dosbox` is aliased to it if possible. In case both derivations are deployed, upstream takes `dosbox`, but dosbox-staging is still accessible. That being said, that might be excessive patching on my part.

Well, perhaps the solution you suggested is the best one and I need to adjust my builds somehow, let's find out :)

How NixOS handles `wine` and `wine-staging`? If there's already established pattern for that, then maybe following the same scheme would be the most intuitive for users?

Our situation is a bit different - we started as staging repo, ended up a fork - but from user perspective, it might be a meaningless distinction.

> Can they share `$XDG_CONFIG_HOME/dosbox` or do they clash?

`$XDG_CONFIG_HOME/dosbox/` does not clash… mostly because upstream does not (will not) respect XDG. In an unlikely possibility, that they will change their minds - actual default config file is called differently (`$XDG_CONFIG_HOME/dosbox/dosbox-staging.conf`).

> Would it make sense at all for someone to want to have both DOSBox and dosbox-staging side-by-side? If not, then I'll retract that.

Unfortunately, yes - people like me (dosbox developers, testers). I presume (perhaps wrongly), that most users just want 1 dosbox installation, that works well for their games.
