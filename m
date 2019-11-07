From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxsmm: init at 1.13
Date: Thu, 07 Nov 2019 22:28:49 +0000
Message-ID: <71498.rc343908150@nixpkgs.nixlore.dev>
In-Reply-To: <71498.patch.6333819c60f3@nixpkgs.nixlore.dev>
References: <71498@nixpkgs.nixlore.dev> <71498.patch.6333819c60f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71498#discussion_r343908150
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxsmm/default.nix b/pkgs/development/libraries/libxsmm/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  prePatch = ''
> +    patchShebangs .
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    make install SHELL=${bash}/bin/bash PREFIX=$out

This should use ```makeFlags = [ "PREFIX=$(out)" ];``` instead of overriding installPhase to be more concise. SHELL is provided automatically.
