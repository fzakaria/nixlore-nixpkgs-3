From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] galario: init at 1.2.1
Date: Thu, 27 Jun 2019 18:56:44 +0000
Message-ID: <63853.rc298322964@nixpkgs.nixlore.dev>
In-Reply-To: <63853@nixpkgs.nixlore.dev>
References: <63853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63853#discussion_r298322964
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/galario/default.nix b/pkgs/applications/science/astronomy/galario/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +  checkInputs = stdenv.lib.optional enablePython pythonPackages.scipy;
> +
> +  sourceRoot = "${name}";
> +
> +  preConfigure = ''
> +    mkdir -p build/external/src/
> +    cp -r ../GreatCMakeCookOff-2.1.9 build/external/src/GreatCMakeCookOff

If you just copy that single file, I'd only add the regular project as `src` and have this in a let binding and then do this:

```suggestion
    cp -r ${greatCmakeCookOff} build/external/src/GreatCMakeCookOff
```
