From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mahotas: fix build, move expression
Date: Sat, 08 Sep 2018 14:29:02 +0000
Message-ID: <46368.rc216131879@nixpkgs.nixlore.dev>
In-Reply-To: <46368.patch.ee897b64ffc8@nixpkgs.nixlore.dev>
References: <46368@nixpkgs.nixlore.dev> <46368.patch.ee897b64ffc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46368#discussion_r216131879
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mahotas/default.nix b/pkgs/development/python-modules/mahotas/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "luispedro";
> +    repo = "mahotas";
> +    rev = "v${version}";
> +    sha256 = "1d2hciag5sxw00qj7qz7lbna477ifzmpgl0cv3xqzjkhkn5m4d7r";
> +  };
> +
> +  patches = [ ./disable-impure-tests.patch ];

How do you know that impurity is causing those test failures? Did you report that upstream?
