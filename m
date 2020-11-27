From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] faustPhysicalModeling: init at 2.20.2
Date: Fri, 27 Nov 2020 17:05:29 +0000
Message-ID: <82642.rc531702172@nixpkgs.nixlore.dev>
In-Reply-To: <82642.patch.754ec218c396@nixpkgs.nixlore.dev>
References: <82642@nixpkgs.nixlore.dev> <82642.patch.754ec218c396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82642#discussion_r531702172
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/faustStk/default.nix b/pkgs/applications/audio/faustStk/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +      faust2lv2  -time -vec -double -gui -nvoices 32 -t 99999 $f
> +    done
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/lib/lv2
> +    mv *.lv2/ $out/lib/lv2
> +    mkdir -p $out/bin

```suggestion
    mkdir -p $out/lib/lv2 $out/bin
    mv *.lv2/ $out/lib/lv2
```
