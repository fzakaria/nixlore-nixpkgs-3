From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix docs example for foldl
Date: Thu, 07 May 2020 22:17:06 +0000
Message-ID: <87186.rc421826532@nixpkgs.nixlore.dev>
In-Reply-To: <87186.patch.448d68c511d4@nixpkgs.nixlore.dev>
References: <87186@nixpkgs.nixlore.dev> <87186.patch.448d68c511d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87186#discussion_r421826532
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -73,7 +73,7 @@ rec {
>         lconcat [ "a" "b" "c" ]
>         => "zabc"
>         # different types
> -       lstrange = foldl (str: int: str + toString (int + 1)) ""
> +       lstrange = foldl (str: int: str + toString (int + 1)) "a"
>         strange [ 1 2 3 4 ]

When we're already at it, this should be `lstrange` here, right?
