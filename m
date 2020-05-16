From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] OldSindhi / MarathiCursive Fonts update
Date: Sat, 16 May 2020 08:54:10 +0000
Message-ID: <87925.rc426134593@nixpkgs.nixlore.dev>
In-Reply-To: <87925.patch.26cbda79292f@nixpkgs.nixlore.dev>
References: <87925@nixpkgs.nixlore.dev> <87925.patch.26cbda79292f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87925#discussion_r426134593
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/oldsindhi/default.nix b/pkgs/data/fonts/oldsindhi/default.nix
> @@ -1,26 +1,25 @@
> [...]
>    postFetch = ''
> -    ${p7zip}/bin/7z x $downloadedFile
> -
> -    install -m444 -Dt $out/share/fonts/truetype OldSindhi/*.ttf
> -    install -m444 -Dt $out/share/doc/${name}    OldSindhi/README OldSindhi/*.txt
> +    tar -xJf $downloadedFile --strip-components=1
> +    install -m444 -Dt $out/share/fonts/truetype *.ttf
> +    install -m444 -Dt $out/share/doc/${name}    README *.txt

```suggestion
    install -m444 -Dt $out/share/doc/${name} README *.txt
```
