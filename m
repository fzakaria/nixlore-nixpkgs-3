From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klayout: init at 0.26.2
Date: Wed, 25 Dec 2019 20:25:10 +0000
Message-ID: <73941.rc361336058@nixpkgs.nixlore.dev>
In-Reply-To: <73941.rc349901520@nixpkgs.nixlore.dev>
References: <73941@nixpkgs.nixlore.dev> <73941.rc349901520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73941#discussion_r361336058
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/klayout/default.nix b/pkgs/applications/misc/klayout/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    qttools
> +    qtxmlpatterns
> +  ];
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    mkdir -p $out/lib
> +    ./build.sh -qt5 -prefix $out/lib -j$NIX_BUILD_CORES

Thx for the suggestion. I tried doing that, however I wasn't able to configure qmake to make use of ruby without effectively duplicating all the lines in `build.sh` related to ruby:
```
preConfigure = ''
 NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -isystem $( ruby -rrbconfig -e "puts (RbConfig::CONFIG['rubyhdrdir'] || ''')" ) "
 NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -isystem $( ruby -rrbconfig -e "puts (RbConfig::CONFIG['rubyarchhdrdir'] || ''')" ) "
'';
qmakeFlags = [
...
"RUBYVERSIONCODE=20605"
];
```
I'm wondering what would be the better option in the light of configuring ruby with qmakeFlags being rather tricky. It seems it might not be worth the effort. Do you have any suggestions? I couldn't find other applications that did embed a ruby-interpreter in nixpkgs.

(Edit: I also checked RPM Sphere and AUR, both of which make use of the `build.sh`.)
