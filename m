From: "lovek323" <lovek323@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roon-server: init 100500363
Date: Sat, 01 Dec 2018 07:01:40 +0000
Message-ID: <51308.rc238055021@nixpkgs.nixlore.dev>
In-Reply-To: <51308@nixpkgs.nixlore.dev>
References: <51308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51308#discussion_r238055021
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/roon/default.nix b/pkgs/servers/roon/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    # Checkers
> +    patchelf \
> +      --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
> +      --set-rpath "${alsaLib}/lib" \
> +      $out/opt/Appliance/check_alsa
> +    patchelf \
> +      --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
> +      $out/opt/Appliance/check_bincompat

Is there a better way of running the `patchelf` here?
