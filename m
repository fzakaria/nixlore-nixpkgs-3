From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helio-workstation: init at 2.2
Date: Mon, 22 Jul 2019 12:57:35 +0000
Message-ID: <65238.rc305830572@nixpkgs.nixlore.dev>
In-Reply-To: <65238.patch.03603200540d@nixpkgs.nixlore.dev>
References: <65238@nixpkgs.nixlore.dev> <65238.patch.03603200540d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65238#discussion_r305830572
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/helio-workstation/default.nix b/pkgs/applications/audio/helio-workstation/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  nativeBuildInputs = [ pkgconfig makeWrapper ];
> +
> +  preBuild = "cd Projects/LinuxMakefile";
> +  buildFlags = [ "CONFIG=Release64" ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    install -m +x build/Helio $out/bin

```suggestion
    install -Dm755  build/Helio $out/bin
```
