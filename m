From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] update most packages I maintain
Date: Sun, 03 Nov 2019 07:57:01 +0000
Message-ID: <72020.rc341839664@nixpkgs.nixlore.dev>
In-Reply-To: <72020.rc341784389@nixpkgs.nixlore.dev>
References: <72020@nixpkgs.nixlore.dev> <72020.rc341784389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72020#discussion_r341839664
X-GitHub-Login: ghost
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

@jonringer Author said that these utilites are not polished to ship, so I removed these lines
