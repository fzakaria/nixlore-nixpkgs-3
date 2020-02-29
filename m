From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pipewire 0.3.0
Date: Sat, 29 Feb 2020 16:19:46 +0000
Message-ID: <81384.rc386038378@nixpkgs.nixlore.dev>
In-Reply-To: <81384.patch.e385778083cc@nixpkgs.nixlore.dev>
References: <81384@nixpkgs.nixlore.dev> <81384.patch.e385778083cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81384#discussion_r386038378
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
> @@ -1,48 +1,101 @@
> [...]
>      rev = version;
> -    sha256 = "1q5wrqnhhs6r49p8yvkw1pl0cnsd4rndxy4h5lvdydwgf1civcwc";
> +    sha256 = "0wrgvn0sc7h2k5zwgwzffyzv70jknnlj9qg8cqfzjib516zz37lj";
>    };
>  
> -  outputs = [ "out" "lib" "dev" "doc" ];
> +  patches = [
> +    # https://gitlab.freedesktop.org/pipewire/pipewire/-/merge_requests/235

I opened this patch so we don't have to do 
```
PKG_CONFIG_SYSTEMD_SYSTEMDUSERUNITDIR = "${placeholder "out"}/lib/systemd/user";
```
