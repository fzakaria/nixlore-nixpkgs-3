From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] simgrid: 3.21 -> 3.22.2
Date: Wed, 15 May 2019 01:46:46 +0000
Message-ID: <61462.rc284061123@nixpkgs.nixlore.dev>
In-Reply-To: <61462.patch.13aa449bab53@nixpkgs.nixlore.dev>
References: <61462@nixpkgs.nixlore.dev> <61462.patch.13aa449bab53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61462#discussion_r284061123
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/simgrid/default.nix b/pkgs/applications/science/misc/simgrid/default.nix
> @@ -17,14 +17,16 @@ let
> [...]
> -  src = fetchFromGitHub {
> -    owner = "simgrid";
> -    repo = "simgrid";
> -    rev = "v${replaceChars ["."] ["_"] version}";
> -    sha256 = "1v0dwlww2wl56ms8lvg5zwffzbmz3sjzpkqc73f714mrc9g02bxs";
> +  pname = "simgrid";
> +  version = "3.22.2";
> +  name = "${pname}-${version}";

This is not required as it will already be set if `pname` and `version` are supplied.
