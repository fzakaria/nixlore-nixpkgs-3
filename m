From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cinnamon.cinnamon-screensaver: init at 4.4.0
Date: Fri, 01 May 2020 16:56:12 +0000
Message-ID: <86069.rc418631453@nixpkgs.nixlore.dev>
In-Reply-To: <86069.rc415371082@nixpkgs.nixlore.dev>
References: <86069@nixpkgs.nixlore.dev> <86069.rc415371082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86069#discussion_r418631453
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

so is this ok? or what should we do?
