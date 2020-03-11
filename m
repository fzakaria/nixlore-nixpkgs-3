From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folding@home: 6.02 -> 7.5.1
Date: Wed, 11 Mar 2020 22:52:43 +0000
Message-ID: <82192.rc391315120@nixpkgs.nixlore.dev>
In-Reply-To: <82192.patch.583bbf643d72@nixpkgs.nixlore.dev>
References: <82192@nixpkgs.nixlore.dev> <82192.patch.583bbf643d72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82192#discussion_r391315120
X-GitHub-Login: jonringer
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

you already have `meta.platforms = [ "x86_64-linux" ]; ` is this even necessary?
