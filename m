From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkchromecast: init at 0.3.8.1
Date: Tue, 19 Mar 2019 16:23:03 +0000
Message-ID: <57033.rc266978343@nixpkgs.nixlore.dev>
In-Reply-To: <57033.patch.f6da38a42b66@nixpkgs.nixlore.dev>
References: <57033@nixpkgs.nixlore.dev> <57033.patch.f6da38a42b66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57033#discussion_r266978343
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mkchromecast/default.nix b/pkgs/applications/networking/mkchromecast/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +  # Patch a relative path referring to a Javascript file, to be absolute.
> +  patchPhase = ''
> +    sed -i "s_\['\./nodejs_['$out/lib/nodejs_" mkchromecast/video.py
> +  '';
> +
> +  installPhase = with lib; let
> +    path = strings.makeSearchPathOutput "" "bin" (lists.remove nodejs packages);

```suggestion
    path = lib.strings.makeSearchPathOutput "" "bin" packages;
```
You can remove `nodejs` from `packages`.
Actually, I think as short as this is the `let` isn't needed.
