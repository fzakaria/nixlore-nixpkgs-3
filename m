From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dvtm: refactor (fix on darwin)
Date: Fri, 21 Sep 2018 18:05:50 +0000
Message-ID: <47103.rc219582344@nixpkgs.nixlore.dev>
In-Reply-To: <47103.patch.32b467bf6a54@nixpkgs.nixlore.dev>
References: <47103@nixpkgs.nixlore.dev> <47103.patch.32b467bf6a54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47103#discussion_r219582344
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dvtm/default.nix b/pkgs/tools/misc/dvtm/default.nix
> @@ -28,7 +39,6 @@ stdenv.mkDerivation rec {
>      description = "Dynamic virtual terminal manager";
>      homepage = http://www.brain-dump.org/projects/dvtm;
>      license = licenses.mit;
> -    platforms = platforms.linux;

Don't remove platforms, use `platforms.unix` or `platforms.linux ++ platforms.darwin`
