From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azimuth: init at 1.0.2
Date: Tue, 09 Apr 2019 12:47:10 +0000
Message-ID: <59071.rc273472243@nixpkgs.nixlore.dev>
In-Reply-To: <59071.patch.9433bcce21d2@nixpkgs.nixlore.dev>
References: <59071@nixpkgs.nixlore.dev> <59071.patch.9433bcce21d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59071#discussion_r273472243
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/azimuth/default.nix b/pkgs/games/azimuth/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  # the game doesn't have an installation procedure
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp out/release/host/bin/azimuth $out/bin/azimuth
> +    cp out/release/host/bin/editor $out/bin/azimuth-editor
> +    cp out/release/host/bin/muse $out/bin/azimuth-muse
> +    cp out/release/host/bin/zfxr $out/bin/azimuth-zfxr

You can simplify this by doing:

```
cp out/release/host/bin/* $out/bin/
```
