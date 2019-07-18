From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video2midi: 0.3.7 -> 0.3.9.1
Date: Thu, 18 Jul 2019 19:35:45 +0000
Message-ID: <64993.rc305082163@nixpkgs.nixlore.dev>
In-Reply-To: <64993@nixpkgs.nixlore.dev>
References: <64993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64993#discussion_r305082163
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/video2midi/default.nix b/pkgs/development/python-modules/video2midi/default.nix
> @@ -1,24 +1,24 @@
> [...]
> -    sha256 = "00ms9iqam3ml6fxf8djki3gyifn8sfzfkkfrdgrvs0sq47wrkc39";
> +    sha256 = "1ndzhfng8z5080n1xkcavw21dm6rjz0x1954v9llifsdmf4cpn8y";
>    };
>  
> -  pythonPath = with python2Packages; [ opencv3_ midiutil pygame pyopengl ];
> -  nativeBuildInputs = with python2Packages; [ python wrapPython ];
> +  pythonPath = with pythonPackages; [ opencv3_ midiutil pygame pyopengl ];
> +  nativeBuildInputs = with pythonPackages; [ python wrapPython ];

This will be uneeded when using `buildPythonApplication`

```suggestion
```
