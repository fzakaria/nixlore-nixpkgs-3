From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boxfort: unstable-2019-09-19 -> unstable-2019-10-09
Date: Wed, 13 Nov 2019 17:51:39 +0000
Message-ID: <73037.rc345907982@nixpkgs.nixlore.dev>
In-Reply-To: <73037.patch.5c1daebdfb6b@nixpkgs.nixlore.dev>
References: <73037@nixpkgs.nixlore.dev> <73037.patch.5c1daebdfb6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73037#discussion_r345907982
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boxfort/default.nix b/pkgs/development/libraries/boxfort/default.nix
> @@ -1,31 +1,35 @@
> [...]
> +    patchShebangs ci/isdir.py
> +  '';
>  
> -  cmakeFlags = [ "-DBXF_FORK_RESILIENCE=OFF" ];
> +  checkInputs = with python37Packages; [ cram ];
>  
>    doCheck = true;
>    preCheck = ''

This should no longer be necessary.
