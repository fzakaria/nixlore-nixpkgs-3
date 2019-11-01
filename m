From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] update most packages I maintain
Date: Fri, 01 Nov 2019 23:42:39 +0000
Message-ID: <72020.rc341784389@nixpkgs.nixlore.dev>
In-Reply-To: <72020.patch.2e836933a0c3@nixpkgs.nixlore.dev>
References: <72020@nixpkgs.nixlore.dev> <72020.patch.2e836933a0c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72020#discussion_r341784389
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kmsxx/default.nix b/pkgs/development/libraries/kmsxx/default.nix
> @@ -1,25 +1,36 @@
> [...]
>  
>    pythonPath = [ ];
>    passthru.python = python;
>  
> +  preConfigure = ''
> +    echo "install(TARGETS kmscube DESTINATION bin)" >> kmscube/CMakeLists.txt
> +    echo "install(TARGETS kmsview kmscapture kmsblank wbcap wbm2m)" >> utils/CMakeLists.txt
> +  '';

should this be upstreamed?
