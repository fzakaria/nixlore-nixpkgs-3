From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv-generic: add meta attribute checking
Date: Mon, 08 May 2017 06:15:00 +0000
Message-ID: <25304.rc115178862@nixpkgs.nixlore.dev>
In-Reply-To: <25304.patch.32ae4bfc20af@nixpkgs.nixlore.dev>
References: <25304@nixpkgs.nixlore.dev> <25304.patch.32ae4bfc20af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25304#discussion_r115178862
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
> @@ -202,6 +205,32 @@ let
> [...]
> +        priority = int;
> +        platforms = listOf str;
> +        hydraPlatforms = listOf str;
> +        broken = bool;
> +
> +        # Weirder stuff that doesn't appear in the documentation?
> +        version = str;
> +        updateWalker = bool;

`updateWalker` seems to be [documented][1].

[1]: <https://github.com/NixOS/nixpkgs/blob/7f7ebe5bf6ecb6fcb3c5d603c8f2e5b927ad0750/doc/meta.xml#L238-L246>
