From: "louisblin" <louisblin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next that includes gcc8
Date: Fri, 20 Nov 2020 13:32:05 +0000
Message-ID: <68244.rc527692016@nixpkgs.nixlore.dev>
In-Reply-To: <68244@nixpkgs.nixlore.dev>
References: <68244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68244#discussion_r527692016
X-GitHub-Login: louisblin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -71,48 +92,61 @@ if disabled
> [...]
>  
>    LANG = "${if python.stdenv.isDarwin then "en_US" else "C"}.UTF-8";
>  
>    # Python packages don't have a checkPhase, only an installCheckPhase
>    doCheck = false;
> -  doInstallCheck = doCheck;
> -  installCheckInputs = checkInputs;
> +  doInstallCheck = attrs.doCheck or true;

After that change, when setting `doCheck = false` you get `doInstallCheck = false or true = true` and tests will still run. As far as I can tell, the python docs still recommend using `doCheck` to control whether tests run, so this looks like a regression.

Should this instead be ?
```
  doInstallCheck = attrs.doCheck or false;
```
That way you get `doInstallCheck = false` if a falsy value other than a bool was set on `doCheck`, such as `doCheck = null`.
