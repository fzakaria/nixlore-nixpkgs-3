From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] abduco: refactor (compile on darwin)
Date: Fri, 21 Sep 2018 18:11:29 +0000
Message-ID: <47124.rc219583954@nixpkgs.nixlore.dev>
In-Reply-To: <47124.patch.1b6d1b01b555@nixpkgs.nixlore.dev>
References: <47124@nixpkgs.nixlore.dev> <47124.patch.1b6d1b01b555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47124#discussion_r219583954
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/abduco/default.nix b/pkgs/tools/misc/abduco/default.nix
> @@ -10,9 +10,10 @@ stdenv.mkDerivation rec {
>          license = licenses.isc;
>          description = "Allows programs to be run independently from its controlling terminal";
>          maintainers = with maintainers; [ pSub ];
> -        platforms = platforms.linux;

Don't remove platforms, without this builds won't be cached anymore.
