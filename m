From: "dreamer" <dreamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dosbox-staging: init at v0.75.0
Date: Sat, 25 Apr 2020 19:47:37 +0000
Message-ID: <85744.rc415130939@nixpkgs.nixlore.dev>
In-Reply-To: <85744.rc415126721@nixpkgs.nixlore.dev>
References: <85744@nixpkgs.nixlore.dev> <85744.rc415126721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85744#discussion_r415130939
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

(dosbox-staging maintainer here, I'm not NixOS user but want to make the packaging experience better and care about end-user experience)

@lourkeur After this change, is it going to be clear to the end users, that dosbox-staging is supposed to be invoked via `dosbox` command?

We have technical reasons for keeping `dosbox` program name, that's why we don't generate `dosbox-staging` binary by default. Program is supposed to be drop-in replacement for upstream DOSBox. This affects also:

- man page (also named `dosbox` to match program name)
- XDG config location (`$XDG_CONFIG_HOME/dosbox/`)

It does not affect icons (`dosbox-staging.{png,svg}`).
