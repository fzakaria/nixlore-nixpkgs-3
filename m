From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nicotine-plus: 1.4.1 -> unstable-2020-05-24
Date: Sun, 29 Nov 2020 02:40:05 +0000
Message-ID: <86683.rc532133367@nixpkgs.nixlore.dev>
In-Reply-To: <86683.patch.d4940ee4afd0@nixpkgs.nixlore.dev>
References: <86683@nixpkgs.nixlore.dev> <86683.patch.d4940ee4afd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86683#discussion_r532133367
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/soulseek/nicotine-plus/default.nix b/pkgs/applications/networking/soulseek/nicotine-plus/default.nix
> @@ -1,44 +1,116 @@
> [...]
> +  # see https://github.com/NixOS/nixpkgs/issues/56943.
> +  strictDeps = false;
> +
>    postPatch = ''
> -    substituteInPlace ./pynicotine/gtkgui/frame.py \
> -      --replace "paths.append(os.getcwd())" "paths.append('"$out"/doc')"
> +    # Remove non-free files.
> +    sh debian/nicotine-rm-nonfree

```suggestion
    sh debian/nicotine-rm-nonfree
```

Please reference bash from nixpkgs.
