From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] broadcom-bt-firmware: init at 12.0.1.1011
Date: Wed, 03 May 2017 20:30:47 +0000
Message-ID: <25478.rc114645367@nixpkgs.nixlore.dev>
In-Reply-To: <25478.patch.7845163d6af8@nixpkgs.nixlore.dev>
References: <25478@nixpkgs.nixlore.dev> <25478.patch.7845163d6af8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25478#discussion_r114645367
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/bt-fw-converter/default.nix b/pkgs/os-specific/linux/firmware/bt-fw-converter/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    mkdir -p ${name}
> +    cp $src ${name}/bt-fw-converter.pl
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp bt-fw-converter.pl $out/bin/bt-fw-converter
> +    chmod +x $out/bin/bt-fw-converter

these three lines can be replaced by a single:

```
install -D -m755 bt-fw-converter.pl $out/bin/bt-fw-converter
```
