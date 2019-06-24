From: "michojel" <michojel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] megasync: init at 4.1.1.0
Date: Mon, 24 Jun 2019 14:22:16 +0000
Message-ID: <63690.rc296748342@nixpkgs.nixlore.dev>
In-Reply-To: <63690.rc296500182@nixpkgs.nixlore.dev>
References: <63690@nixpkgs.nixlore.dev> <63690.rc296500182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63690#discussion_r296748342
X-GitHub-Login: michojel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/megasync/default.nix b/pkgs/applications/misc/megasync/default.nix
> @@ -0,0 +1,143 @@
> [...]
> +          "--without-readline"
> +          "--without-termcap"
> +          "--with-sodium"
> +          "--with-sqlite"
> +          "--with-zlib"
> +    ] ++ stdenv.lib.optionals enableFFmpeg ["--with-ffmpeg"];
> +
> +  # TODO: unless overriden, qmake is called instead ??

Aha! Thanks! Added.
