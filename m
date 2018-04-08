From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Jupyterlab 0.31.12
Date: Sun, 08 Apr 2018 05:49:09 +0000
Message-ID: <38566.rc179936101@nixpkgs.nixlore.dev>
In-Reply-To: <38566.rc179925248@nixpkgs.nixlore.dev>
References: <38566@nixpkgs.nixlore.dev> <38566.rc179925248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38566#discussion_r179936101
X-GitHub-Login: FRidh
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

There is a strong opinion to get rid of the type and use strings instead, but no such (formal) decision has been made. Would it not make sense to keep using the dedicated type for it until decided otherwise? I mean, if people want this they can open an RFC instead of increasing incoherence in the package set.
