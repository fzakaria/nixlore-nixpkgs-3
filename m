From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ranger: 1.9.1 -> 1.9.2
Date: Mon, 10 Sep 2018 06:12:16 +0000
Message-ID: <46454.rc216207213@nixpkgs.nixlore.dev>
In-Reply-To: <46454.patch.4e4a8100a90d@nixpkgs.nixlore.dev>
References: <46454@nixpkgs.nixlore.dev> <46454.patch.4e4a8100a90d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46454#discussion_r216207213
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ranger/default.nix b/pkgs/applications/misc/ranger/default.nix
> @@ -51,6 +51,6 @@ python3Packages.buildPythonApplication rec {
>      homepage = http://ranger.github.io/;
>      license = licenses.gpl3;
>      platforms = platforms.unix;
> -    maintainers = [ maintainers.magnetophon ];
> +    maintainers = [ maintainers.toonn maintainers.magnetophon ];

This must fit the attribute name in `maintainer-list.nix`, so either you write `maintainers.toonnolten` here or you change it to `toonn = ..` in `maintainer-list.nix`. I recommend the second option because it is more convenient to have your maintainer name equal to your github handle.
