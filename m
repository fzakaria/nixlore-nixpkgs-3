From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pharo: 5.0 -> 6.0
Date: Wed, 28 Jun 2017 14:16:41 +0000
Message-ID: <26924.rc124552871@nixpkgs.nixlore.dev>
In-Reply-To: <26924.patch.96600d577045@nixpkgs.nixlore.dev>
References: <26924@nixpkgs.nixlore.dev> <26924.patch.96600d577045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26924#discussion_r124552871
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/pharo/vm/build-vm-legacy.nix b/pkgs/development/pharo/vm/build-vm-legacy.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +    mv vm-display-null vm-display-null.so
> +    mv vm-display-X11 vm-display-X11.so
> +    mv vm-sound-null vm-sound-null.so
> +    mv vm-sound-ALSA vm-sound-ALSA.so
> +    mv pharo pharo-vm
> +
> +    cp * "$prefix/lib/$name"

Better to use ./*.
