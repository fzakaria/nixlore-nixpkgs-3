From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: enable darwin build
Date: Thu, 29 Sep 2016 13:48:53 +0000
Message-ID: <19076.rc81140255@nixpkgs.nixlore.dev>
In-Reply-To: <19076.rc81135451@nixpkgs.nixlore.dev>
References: <19076@nixpkgs.nixlore.dev> <19076.rc81135451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19076#discussion_r81140255
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/dovecot/default.nix b/pkgs/servers/mail/dovecot/default.nix
> @@ -62,6 +62,7 @@ stdenv.mkDerivation rec {
>      "--with-lucene"
>      "--with-icu"
>    ] ++ lib.optional (stdenv.isLinux) "--with-systemdsystemunitdir=$(out)/etc/systemd/system"
> +    ++ lib.optional (stdenv.isDarwin) "--enable-static"

I wonder why it works for the homebrew guys. https://github.com/Homebrew/homebrew-core/blob/master/Formula/dovecot.rb#L36 what does `--disable-dependency-tracking`?
