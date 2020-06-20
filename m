From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gargoyle: 2018.10.06 -> 2019.01.01
Date: Sat, 20 Jun 2020 18:42:22 +0000
Message-ID: <85576.rc443151304@nixpkgs.nixlore.dev>
In-Reply-To: <85576.patch.37d231adfebe@nixpkgs.nixlore.dev>
References: <85576@nixpkgs.nixlore.dev> <85576.patch.37d231adfebe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85576#discussion_r443151304
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gargoyle/default.nix b/pkgs/games/gargoyle/default.nix
> @@ -19,14 +19,15 @@ let
> [...]
> +  version = "2019.1.1";
>  
>    src = fetchFromGitHub {
>      owner = "garglk";
>      repo = "garglk";
> -    rev = "d03391563fa75942fbf8f8deeeacf3a8be9fc3b0";
>      sha256 = "0icwgc25gp7krq6zf66hljydc6vps6bb4knywnrfgnfcmcalqqx9";
> +    rev = version;

Could you move the `rev` attribute between the `repo` and `sha256` attributes? Doesn't change the evaluation of the derivation, but this is the more canonical ordering in `nixpkgs`.
