From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.connexion
Date: Wed, 30 Jan 2019 17:00:42 +0000
Message-ID: <52580.rc252347805@nixpkgs.nixlore.dev>
In-Reply-To: <52580.patch.2437ecacce6a@nixpkgs.nixlore.dev>
References: <52580@nixpkgs.nixlore.dev> <52580.patch.2437ecacce6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52580#discussion_r252347805
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/connexion/default.nix b/pkgs/development/python-modules/connexion/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "zalando";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "1psbql502xa7g8q4m7mpqpdicyb2kffgq9wvrq9jr7ld22k2m282";
> +  };
> +
> +  buildInputs = lib.optional (pythonOlder "3.7") glibcLocales;

Was this was only needed for the tests?

If so you can put it in `checkInputs`.
