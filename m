From: "mpoquet" <mpoquet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] simgrid: 3.21 -> 3.22.2
Date: Mon, 13 May 2019 19:31:52 +0000
Message-ID: <61462.rc283500780@nixpkgs.nixlore.dev>
In-Reply-To: <61462.rc283465025@nixpkgs.nixlore.dev>
References: <61462@nixpkgs.nixlore.dev> <61462.rc283465025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61462#discussion_r283500780
X-GitHub-Login: mpoquet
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

Thanks, I did not know about `fetchFromGitlab`. Should be fixed in aa29b79e8a2.
