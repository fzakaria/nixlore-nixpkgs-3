From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgsanity: init at 0.2.9
Date: Thu, 10 Jan 2019 08:48:42 +0000
Message-ID: <53733.rc246674665@nixpkgs.nixlore.dev>
In-Reply-To: <53733.patch.06339255ca07@nixpkgs.nixlore.dev>
References: <53733@nixpkgs.nixlore.dev> <53733.patch.06339255ca07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53733#discussion_r246674665
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pgsanity/default.nix b/pkgs/development/python-modules/pgsanity/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "markdrago";
> +    repo = "pgsanity";
> +    sha256 = "1imdgzh0nyq43w41wr62wx25wg45fjz3azwybsla81lxxp4rlvjg";
> +    inherit rev;
> +  };
> +
> +  doCheck = false;

What are the reasons to skipi the `checkPhase`? If that's necessary e.g. for impure tests, please leave a comment here as well :)
