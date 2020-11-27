From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] faustPhysicalModeling: init at 2.20.2
Date: Fri, 27 Nov 2020 17:04:21 +0000
Message-ID: <82642.rc531701723@nixpkgs.nixlore.dev>
In-Reply-To: <82642.patch.754ec218c396@nixpkgs.nixlore.dev>
References: <82642@nixpkgs.nixlore.dev> <82642.patch.754ec218c396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82642#discussion_r531701723
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/faustStk/default.nix b/pkgs/applications/audio/faustStk/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  buildInputs = [ faust2jaqt faust2lv2 ];
> +
> +  buildPhase = ''
> +    cd examples/physicalModeling/faust-stk
> +
> +    for f in *.dsp;
> +    do

```suggestion
    for f in *.dsp; do
```
