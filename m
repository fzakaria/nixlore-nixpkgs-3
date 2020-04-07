From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jupp: 31 -> 39
Date: Tue, 07 Apr 2020 05:44:10 +0000
Message-ID: <84538.rc404548599@nixpkgs.nixlore.dev>
In-Reply-To: <84538.rc404504674@nixpkgs.nixlore.dev>
References: <84538@nixpkgs.nixlore.dev> <84538.rc404504674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84538#discussion_r404548599
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupp/default.nix b/pkgs/applications/editors/jupp/default.nix
> @@ -2,17 +2,18 @@
>  , ncurses, gpm
>  }:
>  
> +with stdenv.lib;

Yes, but there's no need for `stdenv.lib` to be available anywhere else but the `meta` block, AFAICS.
