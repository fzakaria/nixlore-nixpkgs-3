From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Flexget: 2.17.14 -> 2.17.20 & Python: 2.7 -> 3.6
Date: Thu, 20 Dec 2018 14:52:31 +0000
Message-ID: <52529.rc243298762@nixpkgs.nixlore.dev>
In-Reply-To: <52529.rc242973402@nixpkgs.nixlore.dev>
References: <52529@nixpkgs.nixlore.dev> <52529.rc242973402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52529#discussion_r243298762
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/flexget/default.nix b/pkgs/applications/networking/flexget/default.nix
> @@ -36,22 +36,25 @@ with python'.pkgs;
> [...]
> +    sed -i -e 's/py27/py36/g' setup.cfg
>    '';
>  
>    # ~400 failures
>    doCheck = false;
>  
>    propagatedBuildInputs = [
> +    python27

because it's needed for deluge and the deluge plugin.
