From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: 2025-final -> 2026.20261101
Date: Mon, 14 Dec 2026 09:08:15 +0000
Message-ID: <582441.rc4910504962@nixpkgs.nixlore.dev>
In-Reply-To: <582441.rc4875394943@nixpkgs.nixlore.dev>
References: <582441@nixpkgs.nixlore.dev> <582441.rc4875394943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582441#discussion_r4910504962
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -438,16 +419,19 @@ let
> [...]
> +      lppl11
>        lppl12
>        lppl13a
>        lppl13c
>        mit
>        ofl
>        publicDomain
> +      unfree

Based on previous experience with the OSDA package: usually texlive remove the nonfree parts in their tar.xz containers, so I suggest checking the content of the packags and then removing unfree using tlpdb-overrides. Normally the texlive database should also update the licence entry, but it's likely they forgot, in which case a question on the texlive mailing list will sort out the situation.
