From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go_1_11: init at 1.11 and set as default
Date: Sun, 26 Aug 2018 17:00:04 +0000
Message-ID: <45630.rc212832572@nixpkgs.nixlore.dev>
In-Reply-To: <45630.rc212830986@nixpkgs.nixlore.dev>
References: <45630@nixpkgs.nixlore.dev> <45630.rc212830986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45630#discussion_r212832572
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/goa/default.nix b/pkgs/development/tools/goa/default.nix
> @@ -21,5 +21,6 @@ buildGoPackage rec {
>      description = "A framework for building microservices in Go using a unique design-first approach";
>      license = licenses.mit;
>      maintainers = [ maintainers.rushmorem ];
> +    broken = true;

goa does indeed build with `buildGo110Package`. I recently had build issues with goa (https://github.com/NixOS/nixpkgs/pull/43328#issuecomment-404128728) so I mistakenly assumed it was _still_ broken.

Fixed and squashed.
