From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kakoune: Prefix version with 'v'
Date: Sun, 18 Nov 2018 19:09:02 +0000
Message-ID: <50617.rc234457376@nixpkgs.nixlore.dev>
In-Reply-To: <50617.patch.7ca64222fdc7@nixpkgs.nixlore.dev>
References: <50617@nixpkgs.nixlore.dev> <50617.patch.7ca64222fdc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50617#discussion_r234457376
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/default.nix b/pkgs/applications/editors/kakoune/default.nix
> @@ -4,11 +4,11 @@ with stdenv.lib;
> [...]
>    name = "kakoune-unstable-${version}";
> -  version = "2018.10.27";
> +  version = "v2018.10.27";
>    src = fetchFromGitHub {
>      repo = "kakoune";
>      owner = "mawww";
> -    rev = "v${version}";
> +    rev = "${version}";

Can do `rev = version` directly.
