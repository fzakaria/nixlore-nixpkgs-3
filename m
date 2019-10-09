From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] criterion: init at 2.3.3
Date: Wed, 09 Oct 2019 11:54:24 +0000
Message-ID: <70403.rc332970389@nixpkgs.nixlore.dev>
In-Reply-To: <70403.patch.b76e290d8038@nixpkgs.nixlore.dev>
References: <70403@nixpkgs.nixlore.dev> <70403.patch.b76e290d8038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70403#discussion_r332970389
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boxfort/default.nix b/pkgs/development/libraries/boxfort/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  cmakeFlags = [ "-DBXF_FORK_RESILIENCE=OFF" ];
> +
> +  doCheck = true;
> +  preCheck = ''
> +    export LD_LIBRARY_PATH=`pwd`:$LD_LIBRARY_PATH
> +  '';
> +

Please consider adding
```
outputs = [ "dev" "out" ];
```
And using `boxfort.dev` in the other nix expression.
For more information, see https://nixos.org/nixpkgs/manual/#sec-multiple-outputs-
