From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-history: Add tests
Date: Fri, 13 Dec 2019 23:16:13 +0000
Message-ID: <75625.rc357867747@nixpkgs.nixlore.dev>
In-Reply-To: <75625.patch.c98d54a3e9ff@nixpkgs.nixlore.dev>
References: <75625@nixpkgs.nixlore.dev> <75625.patch.c98d54a3e9ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75625#discussion_r357867747
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-history/default.nix b/pkgs/shells/zsh/zsh-history/default.nix
> @@ -29,4 +29,8 @@ buildGoModule rec {
>      platforms = platforms.unix;
>      maintainers = with maintainers; [ kampka ];
>    };
> +
> +  passthru.tests = {
> +    installed-tests = nixosTests.zsh-history;

the installed-tests attribute is used for gnome installed tests (though it's used for freedesktop too).
Could you name it to what the actual test case is/does?
