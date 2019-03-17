From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commandergenius: update and move to gitlab
Date: Sun, 17 Mar 2019 22:29:51 +0000
Message-ID: <57740.rc266263048@nixpkgs.nixlore.dev>
In-Reply-To: <57740.patch.3dea044779e0@nixpkgs.nixlore.dev>
References: <57740@nixpkgs.nixlore.dev> <57740.patch.3dea044779e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57740#discussion_r266263048
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/commandergenius/default.nix b/pkgs/games/commandergenius/default.nix
> @@ -1,16 +1,14 @@
> [...]
> -  src = fetchFromGitHub {
> -    owner = "gerstrong";
> -    repo = "Commander-Genius";
> -    rev = "v${version}";
> -    sha256 = "1mfw25pgr492ayqw3b85mwp20wh6anrr90gdy605nv1yjma62pmj";
> +  src = fetchurl {
> +    url = "https://gitlab.com/Dringgstein/Commander-Genius/-/archive/v${version}/Commander-Genius-v${version}.tar.gz";
> +    sha256 = "0jk6g72yarbwzga38rl1fzqd0wg2rcwb1xi2rsx1ac53kz2k0522";

Please use `fetchFromGitLab` instead.
