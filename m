From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoom-us: fix web login
Date: Thu, 19 Dec 2019 20:34:18 +0000
Message-ID: <76056.rc360102149@nixpkgs.nixlore.dev>
In-Reply-To: <76056.rc360101927@nixpkgs.nixlore.dev>
References: <76056@nixpkgs.nixlore.dev> <76056.rc360101927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76056#discussion_r360102149
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
> @@ -95,9 +95,28 @@ in mkDerivation {
> [...]
> +    cat > $out/bin/zoom-us <<EOF
> +    #!${bash}/bin/bash
> +    (
> +      cd $out/share/zoom-us
> +      exec ./ZoomLauncher
> +    )
> +    EOF
> +    chmod +x $out/bin/zoom-us

comment also why that is needed.
