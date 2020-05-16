From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] OldSindhi / MarathiCursive Fonts update
Date: Sat, 16 May 2020 08:52:54 +0000
Message-ID: <87925.rc426134517@nixpkgs.nixlore.dev>
In-Reply-To: <87925.patch.49436a7613b6@nixpkgs.nixlore.dev>
References: <87925@nixpkgs.nixlore.dev> <87925.patch.49436a7613b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87925#discussion_r426134517
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/marathi-cursive/default.nix b/pkgs/data/fonts/marathi-cursive/default.nix
> @@ -1,21 +1,19 @@
> [...]
>    postFetch = ''
> -    ${p7zip}/bin/7z x $downloadedFile
> -    cd MarathiCursive
> -
> +    tar -xJf $downloadedFile --strip-components=1
>      install -m444 -Dt $out/share/fonts/marathi-cursive *.otf *.ttf
> -    install -m444 -Dt $out/share/doc/${name}           README *.txt
> +    install -m444 -Dt $out/share/doc/${name}  README *.txt

```suggestion
    install -m444 -Dt $out/share/doc/${name} README *.txt
```
