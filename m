From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folding@home: 6.02 -> 7.5.1
Date: Fri, 13 Mar 2020 10:01:06 +0000
Message-ID: <82192.rc392131902@nixpkgs.nixlore.dev>
In-Reply-To: <82192.rc391315120@nixpkgs.nixlore.dev>
References: <82192@nixpkgs.nixlore.dev> <82192.rc391315120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82192#discussion_r392131902
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/foldingathome/client.nix b/pkgs/applications/science/misc/foldingathome/client.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +    src =
> +      if stdenv.hostPlatform.system == "x86_64-linux" then
> +        fetchurl {
> +          url = "https://download.foldingathome.org/releases/public/release/fahclient/debian-stable-64bit/v${majMin}/fahclient_${version}_amd64.deb";
> +          hash = "sha256-7+RwYdMoZnJZwYFbmLxsN9ozk2P7jpOGZz9qlvTTfSY=";
> +        }
> +      else throw "${pname}-${version} is not supported on ${stdenv.hostPlatform.system}";

yeah good point
