From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mawled: init at 20170517
Date: Sat, 20 May 2017 10:23:03 +0000
Message-ID: <25858.rc117606743@nixpkgs.nixlore.dev>
In-Reply-To: <25858.patch.9bb76995eb29@nixpkgs.nixlore.dev>
References: <25858@nixpkgs.nixlore.dev> <25858.patch.9bb76995eb29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25858#discussion_r117606743
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/mawled/default.nix b/pkgs/applications/window-managers/mawled/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +      Mawled is a basic X11 tiling window manager,
> +      inspired by XMonad, though with fewer features.
> +    '';
> +    homepage = "https://github.com/tomhrr/mawled";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ amiloradovsky ];
> +    platforms = with platforms; [ "i686-linux" "x86_64-linux" ];
> +    # The Dale port is currently present only on these platforms

You do not have to make this explicit. hydra will not built this package, if the buildInputs are not available on the target platform. 

```
platforms = platforms.linux;
```

should be good to go.
