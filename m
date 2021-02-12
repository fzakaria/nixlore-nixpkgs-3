From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dat-fox-helper: init at 0.2.1
Date: Fri, 12 Feb 2021 15:12:59 +0000
Message-ID: <84791.rc575294151@nixpkgs.nixlore.dev>
In-Reply-To: <84791.rc574601520@nixpkgs.nixlore.dev>
References: <84791@nixpkgs.nixlore.dev> <84791.rc574601520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84791#discussion_r575294151
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default-v10.nix b/pkgs/development/node-packages/default-v10.nix
> @@ -29,6 +29,22 @@ nodePackages // {
>      buildInputs = [ nodePackages.node-gyp-build pkgs.libtool pkgs.autoconf pkgs.automake ];
>    };
>  
> +  dat-fox-helper = nodePackages."dat-fox-helper-git://github.com/sammacbeth/dat-fox-helper#v0.2.1 ".override {

And yet it's necessary, as the package is not present on npm and so it has to be referenced by url
