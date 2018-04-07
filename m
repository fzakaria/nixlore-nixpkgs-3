From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Jupyterlab 0.31.12
Date: Sat, 07 Apr 2018 21:10:11 +0000
Message-ID: <38566.rc179927959@nixpkgs.nixlore.dev>
In-Reply-To: <38566.rc179925248@nixpkgs.nixlore.dev>
References: <38566@nixpkgs.nixlore.dev> <38566.rc179925248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38566#discussion_r179927959
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyterlab/default.nix b/pkgs/development/python-modules/jupyterlab/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  # No tests in archive
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Jupyter lab environment notebook server extension.";
> +    license = with licenses; [ bsd3 ];
> +    homepage = "http://jupyter.org/";

There is no consensus on that in nixpkgs. URL literals get transformed into strings so it doesn't make any practical difference. This is unlike path literals which do have a different type.
