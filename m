From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] faustPhysicalModeling: init at 2.20.2
Date: Sat, 05 Jun 2021 14:55:03 +0000
Message-ID: <82642.rc646000103@nixpkgs.nixlore.dev>
In-Reply-To: <82642.patch.754ec218c396@nixpkgs.nixlore.dev>
References: <82642@nixpkgs.nixlore.dev> <82642.patch.754ec218c396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82642#discussion_r646000103
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/faustStk/default.nix b/pkgs/applications/audio/faustStk/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    cd examples/physicalModeling/faust-stk
> +
> +    for f in *.dsp; do
> +      faust2jaqt -time -vec  -midi -nvoices 8 -t 99999 $f
> +    done
> +
> +    for f in *.dsp; do
> +      faust2lv2  -time -vec -double -gui -nvoices 32 -t 99999 $f

```suggestion
      faust2jaqt -time -vec  -midi -nvoices 8 -t 99999 $f
      faust2lv2  -time -vec -double -gui -nvoices 32 -t 99999 $f
```
