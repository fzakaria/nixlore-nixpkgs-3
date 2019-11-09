From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monero: 0.14.1.0 -> 0.15.0.0
Date: Sat, 09 Nov 2019 18:35:57 +0000
Message-ID: <73124.rc344456431@nixpkgs.nixlore.dev>
In-Reply-To: <73124.patch.dcd992184808@nixpkgs.nixlore.dev>
References: <73124@nixpkgs.nixlore.dev> <73124.patch.dcd992184808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73124#discussion_r344456431
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/monero/default.nix b/pkgs/applications/blockchains/monero/default.nix
> @@ -8,36 +8,34 @@
> [...]
>    pname = "monero";
> -  version = "0.14.1.0";
> -
> -  src = fetchgit {
> -    url    = "https://github.com/monero-project/monero.git";
> -    rev    = "v${version}";
> -    sha256 = "1asa197fad81jfv12qgaa7y7pdr1r1pda96m9pvivkh4v30cx0nh";
> +  version = "0.15.0.0";

Are you sure about this? Monero has several submodules and at least unbound and miniupnpc are custom.

EDIT:
Ok, I missed the `fetchSubmodules = true;`
