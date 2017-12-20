From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pup: rename attr, go-pup -> pup, clean up, 20160425-e76307d -> 0.4.0, add meta
Date: Wed, 20 Dec 2017 00:56:19 +0000
Message-ID: <32872.rc157915023@nixpkgs.nixlore.dev>
In-Reply-To: <32872.patch.c8adf829283c@nixpkgs.nixlore.dev>
References: <32872@nixpkgs.nixlore.dev> <32872.patch.c8adf829283c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32872#discussion_r157915023
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pup/default.nix b/pkgs/development/tools/pup/default.nix
> @@ -1,15 +1,23 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    description = "Streaming HTML processor/selector";
> +    homepage = "https://${goPackagePath}";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ yegortimoshenko ];
> +    platforms = platforms.all;

FYI `buildGoPackage` automatically sets platforms, but setting it explicitly is also fine. (I checked again to see if it automatically sets homepage, but it does not. You may as well make it do in `pkgs/development/go-modules/generic/default.nix`.)
