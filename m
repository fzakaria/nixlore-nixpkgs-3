From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: 2025-final -> 2026.20261101
Date: Sun, 20 Dec 2026 20:48:37 +0000
Message-ID: <582441.rc4994944976@nixpkgs.nixlore.dev>
In-Reply-To: <582441.patch.d84912bf2bcb@nixpkgs.nixlore.dev>
References: <582441@nixpkgs.nixlore.dev> <582441.patch.d84912bf2bcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582441#discussion_r4994944976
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

To reiterate in review: TeX Live schemes must not be unfree. Unfree packages must be temporarily removed from the relevant .deps attribute until the situation is clarify (it's very likely that the non-free parts have already been removed from TeX Live and the license metadata is stale).
