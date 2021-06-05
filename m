From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] faustPhysicalModeling: init at 2.20.2
Date: Sat, 05 Jun 2021 14:54:46 +0000
Message-ID: <82642.rc646000042@nixpkgs.nixlore.dev>
In-Reply-To: <82642.patch.754ec218c396@nixpkgs.nixlore.dev>
References: <82642@nixpkgs.nixlore.dev> <82642.patch.754ec218c396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82642#discussion_r646000042
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/faustStk/default.nix b/pkgs/applications/audio/faustStk/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    mkdir -p $out/lib/lv2 $out/bin
> +    mv *.lv2/ $out/lib/lv2
> +    for f in $(find . -executable -type f); do
> +      cp $f $out/bin/
> +    done
> +  '';
> +  meta = with stdenv.lib; {
> +    description = "the physical modeling instruments included with faust, compiled as jack standalone and lv2 instruments";

```suggestion
    description = "The physical modeling instruments included with faust, compiled as jack standalone and lv2 instruments";
```
