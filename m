From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita: fixed missing python path
Date: Tue, 21 May 2019 10:07:05 +0000
Message-ID: <61653.rc285949406@nixpkgs.nixlore.dev>
In-Reply-To: <61653.rc285800160@nixpkgs.nixlore.dev>
References: <61653@nixpkgs.nixlore.dev> <61653.rc285800160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61653#discussion_r285949406
X-GitHub-Login: vcunat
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

My understanding is that this wraps python scripts, by default in `$out/bin`... but krita has no scripts in there.  It would perhaps be possible and cleaner to find all/relevant scripts in the output and patch them like this, but I expect the approach of this PR to be easier.
