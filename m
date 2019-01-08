From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.poetry: init at 0.12.10
Date: Tue, 08 Jan 2019 02:25:59 +0000
Message-ID: <53599.rc245861061@nixpkgs.nixlore.dev>
In-Reply-To: <53599.patch.1b221099042d@nixpkgs.nixlore.dev>
References: <53599@nixpkgs.nixlore.dev> <53599.patch.1b221099042d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53599#discussion_r245861061
X-GitHub-Login: worldofpeace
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

Isn't `pytest` the new hotness?
