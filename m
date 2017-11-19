From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsboat: init at 2.10.1
Date: Sun, 19 Nov 2017 08:58:44 +0000
Message-ID: <31802.rc151858629@nixpkgs.nixlore.dev>
In-Reply-To: <31802.patch.ff3dcbbd78e4@nixpkgs.nixlore.dev>
References: <31802@nixpkgs.nixlore.dev> <31802.patch.ff3dcbbd78e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31802#discussion_r151858629
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/newsboat/default.nix b/pkgs/applications/networking/feedreaders/newsboat/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    # use gettext instead of libintlOrEmpty so we have access to the msgfmt
> +    # command
> +    = [ asciidoc sqlite curl pkgconfig libxml2
> +      stfl json-c-0-11 ncurses gettext perl libiconv ]
> +      ++ stdenv.lib.optional stdenv.isDarwin makeWrapper;
> +
> +  preBuild = ''
> +    substituteInPlace config.sh \

I guess that for patching files in a package the `patchPhase` should preferably be used
