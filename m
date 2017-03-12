From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pip tools
Date: Sun, 12 Mar 2017 18:40:42 +0000
Message-ID: <23801.rc105565195@nixpkgs.nixlore.dev>
In-Reply-To: <23801.patch.a3c03eb11fff@nixpkgs.nixlore.dev>
References: <23801@nixpkgs.nixlore.dev> <23801.patch.a3c03eb11fff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23801#discussion_r105565195
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -18874,6 +18874,26 @@ in {
> [...]
>    };
>  
> +  pip-tools = buildPythonPackage rec {
> +    pname = "pip-tools";
> +    version = "1.8.1rc3";
> +    name = "${pname}-${version}";
> +
> +    src = pkgs.fetchurl {

Does `fetchPypi` works here?
