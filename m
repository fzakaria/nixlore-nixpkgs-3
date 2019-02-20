From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fltrdr: init at 0.1.0
Date: Wed, 20 Feb 2019 08:12:52 +0000
Message-ID: <56048.rc258371099@nixpkgs.nixlore.dev>
In-Reply-To: <56048.rc258105278@nixpkgs.nixlore.dev>
References: <56048@nixpkgs.nixlore.dev> <56048.rc258105278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56048#discussion_r258371099
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fltrdr/default.nix b/pkgs/tools/misc/fltrdr/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +      searching text. The program has a play mode that moves the reader forward
> +      one word at a time, along with a configurable words per minute (WPM),
> +      setting.
> +    '';
> +
> +    platforms  = platforms.linux; # can only test linux
> +    license    = licenses.mit;
> +    maintainer = [ stdenv.maintainers.matthiasbeyer ];

should also be `maintainers = [ maintainers.matthiasbeyer ];` and not maintainer in singular. Otherwise it breaks eval.
