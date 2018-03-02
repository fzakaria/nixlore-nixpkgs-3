From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Hangups at 0.4.4
Date: Fri, 02 Mar 2018 19:54:21 +0000
Message-ID: <36189.rc171947538@nixpkgs.nixlore.dev>
In-Reply-To: <36189.rc171739234@nixpkgs.nixlore.dev>
References: <36189@nixpkgs.nixlore.dev> <36189.rc171739234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36189#discussion_r171947538
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/hangups/default.nix b/pkgs/applications/networking/instant-messengers/hangups/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +        pythonPackages.multidict
> +        pythonPackages.yarl
> +        pythonPackages.idna-ssl
> +      ];
> +      doCheck = false; 
> +      name = "aiohttp-2.3.10";
> +    }; 
> +    ReParser = python3.pkgs.buildPythonPackage rec {

No, for every package in `pythonPackages` that you need a different version of, you have to use
```
<package> = super.<package>.overridePythonAttrs (oldAttrs: {
  version = "x.y.z";
  src = oldAttrs.src.override {
    inherit version;
    sha256 = "...";
  };
});
```
