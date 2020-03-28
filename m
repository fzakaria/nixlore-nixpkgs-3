From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.bravia_tv: init at 1.0.1
Date: Sat, 28 Mar 2020 06:54:07 +0000
Message-ID: <78014.rc399628957@nixpkgs.nixlore.dev>
In-Reply-To: <78014@nixpkgs.nixlore.dev>
References: <78014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78014#discussion_r399628957
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bravia_tv/default.nix b/pkgs/development/python-modules/bravia_tv/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "0jlrin5qw3ny2r961y5divd5xa9giprxhhxdc84rjlq9qdmnsk68";
> +  };
> +
> +  propagatedBuildInputs = [ requests ];
> +
> +  # package does not include tests
> +  doCheck = false;

```suggestion
  doCheck = false;
  
  pythonImportsCheck = [ "bravia_tv" ];
```
