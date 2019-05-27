From: "d3rped" <d3rped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita: fixed missing python path
Date: Mon, 27 May 2019 22:50:44 +0000
Message-ID: <61653.rc287891393@nixpkgs.nixlore.dev>
In-Reply-To: <61653.rc285800160@nixpkgs.nixlore.dev>
References: <61653@nixpkgs.nixlore.dev> <61653.rc285800160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61653#discussion_r287891393
X-GitHub-Login: d3rped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/krita/default.nix b/pkgs/applications/graphics/krita/default.nix
> @@ -44,6 +44,12 @@ mkDerivation rec {
>      "-DCMAKE_BUILD_TYPE=RelWithDebInfo"
>    ];
>  
> +  postInstall = ''
> +    for i in $out/bin/*; do
> +      wrapProgram $i --prefix PYTHONPATH : "$PYTHONPATH"

I would like some feedback on whether I should keep it as it is or change it to use `buildPythonPath`.
Also, once everything is done I should I [squash my commits](https://nixos.org/nixpkgs/manual/#submitting-changes-making-patches)?

In any case, I really appreciate the amount of feedback I've gotten so far.  Thanks a lot!
