From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bash-supergenpass: init at 2012-11-02
Date: Tue, 26 Sep 2017 09:19:09 +0000
Message-ID: <29797.rc141001407@nixpkgs.nixlore.dev>
In-Reply-To: <29797.rc140999650@nixpkgs.nixlore.dev>
References: <29797@nixpkgs.nixlore.dev> <29797.rc140999650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29797#discussion_r141001407
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/bash-supergenpass/default.nix b/pkgs/tools/security/bash-supergenpass/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    wrapProgram "$out/bin/supergenpass" --prefix PATH : "${stdenv.lib.makeBinPath [ openssl coreutils gnugrep ]}"
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Bash shell-script implementation of SuperGenPass password generation";
> +    longDescription = ''
> +      Bash shell-script implementation of SuperGenPass password generation
> +      Usage: ./supergenpass.sh <domain> [ <length> ]

Well, bash-supergenpass does not have an `--help` argument, so I put the usage there. Is there a more appropriate place where to put it?
