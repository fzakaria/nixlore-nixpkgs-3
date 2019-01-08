From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.poetry: init at 0.12.10
Date: Tue, 08 Jan 2019 02:27:09 +0000
Message-ID: <53599.rc245861188@nixpkgs.nixlore.dev>
In-Reply-To: <53599.rc245861061@nixpkgs.nixlore.dev>
References: <53599@nixpkgs.nixlore.dev> <53599.rc245861061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53599#discussion_r245861188
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pastel/default.nix b/pkgs/development/python-modules/pastel/default.nix
> @@ -1,16 +1,21 @@
> [...]
>    };
>  
>    enableParallelBuilding = true;
>  
> -  doCheck = !isPy3k;
> +  checkInputs = [ pytest ];
> +  checkPhase = ''
> +    py.test tests -sq

[Fair point](https://stackoverflow.com/a/41893170).
