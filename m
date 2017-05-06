From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lightworks: init at 14.0.0
Date: Sat, 06 May 2017 12:47:22 +0000
Message-ID: <25552.rc115119717@nixpkgs.nixlore.dev>
In-Reply-To: <25552.patch.7a9efec8edd0@nixpkgs.nixlore.dev>
References: <25552@nixpkgs.nixlore.dev> <25552.patch.7a9efec8edd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25552#discussion_r115119717
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/lightworks/default.nix b/pkgs/applications/video/lightworks/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +    installPhase = ''
> +      mkdir -p $out/bin
> +      cp usr/bin/lightworks $out/bin
> +      sed -i "s|/usr/lib/lightworks|$out/lib/lightworks|g" $out/bin/lightworks
> +
> +      cp -r usr/lib $out
> +
> +# /usr/share/fonts is not normally searched

Missing indentation.
