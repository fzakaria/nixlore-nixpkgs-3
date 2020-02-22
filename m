From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s-tui: migrate to python3
Date: Sat, 22 Feb 2020 15:25:33 +0000
Message-ID: <80628.rc382920021@nixpkgs.nixlore.dev>
In-Reply-To: <80628.rc382740083@nixpkgs.nixlore.dev>
References: <80628@nixpkgs.nixlore.dev> <80628.rc382740083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80628#discussion_r382920021
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/s-tui/default.nix b/pkgs/tools/system/s-tui/default.nix
> @@ -1,19 +1,23 @@
> [...]
> +  propagatedBuildInputs = with python3Packages; [
>      urwid
>      psutil
>    ];
>  
> +  checkInputs = [
> +    glibcLocales
> +  ];

Updated.
