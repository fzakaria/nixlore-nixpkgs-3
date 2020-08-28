From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cinnamon.cinnamon-screensaver: init at 4.4.0
Date: Fri, 28 Aug 2020 23:21:13 +0000
Message-ID: <86069.rc479571799@nixpkgs.nixlore.dev>
In-Reply-To: <86069.rc415371082@nixpkgs.nixlore.dev>
References: <86069@nixpkgs.nixlore.dev> <86069.rc415371082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86069#discussion_r479571799
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/iso-flags/default.nix b/pkgs/data/icons/iso-flags/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  buildPhase = ''
> +    make ${stdenv.lib.escapeShellArgs targets}
> +  '';
> +  
> +  installPhase = ''
> +    mkdir -p $out/share
> +    mv build $out/share/iso-flags
> +  '';

Don't know if that's what the authors intent, as the project is less about installable icon sets, more about generating the resources. It's just the linuxmint team that decided to package it up
