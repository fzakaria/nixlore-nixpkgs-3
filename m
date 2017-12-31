From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitlbee-discord: init at 2017-12-27
Date: Sun, 31 Dec 2017 14:37:07 +0000
Message-ID: <33212.rc159141468@nixpkgs.nixlore.dev>
In-Reply-To: <33212.patch.6ae70046d60d@nixpkgs.nixlore.dev>
References: <33212@nixpkgs.nixlore.dev> <33212.patch.6ae70046d60d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33212#discussion_r159141468
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/bitlbee-discord/default.nix b/pkgs/applications/networking/instant-messengers/bitlbee-discord/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    rev = "6a03db169ad44fee55609ecd16e19f3c0f99a182";
> +    owner = "sm00th";
> +    repo = "bitlbee-discord";
> +    sha256 = "1ci9a12c6zg8d6i9f95pq6dal79cp4klmmsyj8ag2gin90kl3x95";
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig ];
> +  buildInputs = [ bitlbee autoconf automake libtool glib ];

I expect autoconf, automake, and libtool can be treated as native inputs as well.  You can also try replacing them with `autoreconfHook`, it adds those things & does autogen and whatnot.
