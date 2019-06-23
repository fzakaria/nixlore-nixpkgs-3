From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] megasync: init at 4.1.1.0
Date: Sun, 23 Jun 2019 22:12:37 +0000
Message-ID: <63690.rc296500182@nixpkgs.nixlore.dev>
In-Reply-To: <63690.patch.a2585fff2389@nixpkgs.nixlore.dev>
References: <63690@nixpkgs.nixlore.dev> <63690.patch.a2585fff2389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63690#discussion_r296500182
X-GitHub-Login: markuskowa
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

Setting `dontUseQmakeConfigure = true;` will do the job here. You can then also remove the `configureScript` line above.
