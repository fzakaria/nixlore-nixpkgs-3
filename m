From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] Use qt5's mkDerivation in packages that otherwise crash
Date: Tue, 07 Apr 2020 22:26:54 +0000
Message-ID: <84673.rc405149859@nixpkgs.nixlore.dev>
In-Reply-To: <84673.patch.a0a076b8570e@nixpkgs.nixlore.dev>
References: <84673@nixpkgs.nixlore.dev> <84673.patch.a0a076b8570e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84673#discussion_r405149859
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/awesomebump/default.nix b/pkgs/applications/graphics/awesomebump/default.nix
> @@ -22,7 +22,7 @@ let
>        install -D bin-linux/QtnPEG $out/bin/QtnPEG
>      '';
>    };
> -in stdenv.mkDerivation {
> +in mkDerivation {

There's another `mkDerivation` above, not sure whether that also needs replacing.
Edit: well it uses qt libraries so I suppose the answer is yes -> replaced.
