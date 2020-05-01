From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cinnamon.cinnamon-screensaver: init at 4.4.0
Date: Fri, 01 May 2020 16:55:45 +0000
Message-ID: <86069.rc418631217@nixpkgs.nixlore.dev>
In-Reply-To: <86069.rc415371026@nixpkgs.nixlore.dev>
References: <86069@nixpkgs.nixlore.dev> <86069.rc415371026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86069#discussion_r418631217
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/iso-flags/default.nix b/pkgs/data/icons/iso-flags/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  
> +  postPatch = ''
> +    patchShebangs .
> +  '';
> +  
> +  buildPhase = ''
> +    make ${stdenv.lib.escapeShellArgs targets}
> +  '';

I'm overriding this in some places for cinnamon-screensaver so it's better to have this here, that way I'll save some headaches with the overrides (they're only using specific parts of that set - as the entire is too big)
