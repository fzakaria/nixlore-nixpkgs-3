From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] faustPhysicalModeling: init at 2.20.2
Date: Fri, 27 Nov 2020 17:06:03 +0000
Message-ID: <82642.rc531702406@nixpkgs.nixlore.dev>
In-Reply-To: <82642.patch.d31157561948@nixpkgs.nixlore.dev>
References: <82642@nixpkgs.nixlore.dev> <82642.patch.d31157561948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82642#discussion_r531702406
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/faustPhysicalModeling/default.nix b/pkgs/applications/audio/faustPhysicalModeling/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/lib/lv2
> +    mv *.lv2/ $out/lib/lv2
> +    mkdir -p $out/bin
> +    for f in $(find . -executable -type f);
> +    do

```suggestion
    mkdir -p $out/lib/lv2 $out/bin
    mv *.lv2/ $out/lib/lv2
    for f in $(find . -executable -type f); do
```
