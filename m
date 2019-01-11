From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] google-music-scripts: init at 3.0.0
Date: Fri, 11 Jan 2019 00:02:30 +0000
Message-ID: <53782.rc246965751@nixpkgs.nixlore.dev>
In-Reply-To: <53782.patch.2c78b87f5eb4@nixpkgs.nixlore.dev>
References: <53782@nixpkgs.nixlore.dev> <53782.patch.2c78b87f5eb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53782#discussion_r246965751
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pprintpp/default.nix b/pkgs/development/python-modules/pprintpp/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    sha256 = "00v4pkyiqc0y9qjnp3br58a4k5zwqdrjjxbcsv39vx67w84630pa";
> +  };
> +
> +  patches = [ ./nose_parameterized.patch ];
> +
> +  checkInputs = [ nose parameterized ];
> +  checkPhase = ''
> +    python test.py

```suggestion
    ${python.interpreter} test.py
```
