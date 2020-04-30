From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ventoy: init at 1.0.07
Date: Thu, 30 Apr 2020 20:52:04 +0000
Message-ID: <86382.rc418281805@nixpkgs.nixlore.dev>
In-Reply-To: <86382.patch.f09655337b69@nixpkgs.nixlore.dev>
References: <86382@nixpkgs.nixlore.dev> <86382.patch.f09655337b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86382#discussion_r418281805
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ventoy/default.nix b/pkgs/tools/misc/ventoy/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    cp -r . $out
> +    mkdir -p $out/bin
> +    makeWrapper $out/Ventoy2Disk.sh $out/bin/ventoy

```suggestion
    ln -s $out/Ventoy2Disk.sh $out/bin/ventoy
```
