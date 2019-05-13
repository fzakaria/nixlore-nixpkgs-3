From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] simgrid: 3.21 -> 3.22.2
Date: Mon, 13 May 2019 17:57:59 +0000
Message-ID: <61462.rc283465025@nixpkgs.nixlore.dev>
In-Reply-To: <61462.patch.13aa449bab53@nixpkgs.nixlore.dev>
References: <61462@nixpkgs.nixlore.dev> <61462.patch.13aa449bab53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61462#discussion_r283465025
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/simgrid/default.nix b/pkgs/applications/science/misc/simgrid/default.nix
> @@ -18,13 +18,12 @@ in
> [...]
> +  version = "3.22.2";
>  
> -  src = fetchFromGitHub {
> -    owner = "simgrid";
> -    repo = "simgrid";
> -    rev = "v${replaceChars ["."] ["_"] version}";
> -    sha256 = "1v0dwlww2wl56ms8lvg5zwffzbmz3sjzpkqc73f714mrc9g02bxs";
> +  src = fetchgit {

There's `fetchFromGitLab`. You just need to supply `domain = "framagit.org"`.
That'll download the tarball directly without needing to fetch all the git stuff, just like `fetchFromGitHub`.
