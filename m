From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydron: init at 2018-07-11
Date: Sun, 15 Jul 2018 22:30:12 +0000
Message-ID: <43308.rc202556588@nixpkgs.nixlore.dev>
In-Reply-To: <43308.patch.920f1bc190e7@nixpkgs.nixlore.dev>
References: <43308@nixpkgs.nixlore.dev> <43308.patch.920f1bc190e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43308#discussion_r202556588
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/hydron/default.nix b/pkgs/servers/hydron/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  version = "2018-07-13";
> +  rev = "0b448ecf0f2695135e364cbf3026d925ecaa7a04";
> +  goPackagePath = "github.com/bakape/hydron";
> +  goDeps = ./deps.nix;
> +
> +  src = fetchgit {
> +    inherit rev;
> +    url = "https://github.com/bakape/hydron";

Use `fetchFromGitHub` instead
