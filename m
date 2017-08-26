From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] axoloti: init at 1.0.12
Date: Sat, 26 Aug 2017 13:06:05 +0000
Message-ID: <28328.rc135388633@nixpkgs.nixlore.dev>
In-Reply-To: <28328@nixpkgs.nixlore.dev>
References: <28328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28328#discussion_r135388633
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/axoloti/default.nix b/pkgs/applications/audio/axoloti/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/bin $out/share/axoloti
> +
> +    cp -r doc firmware chibios platform_linux CMSIS *.txt $out/share/axoloti/
> +    install -vD dist/Axoloti.jar $out/share/axoloti/
> +
> +    cat > $out/bin/axoloti <<EOF

makeWrapper is preferred here, see https://nixos.org/nixpkgs/manual/#sec-language-java as an example
