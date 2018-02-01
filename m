From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] digitalbitbox: init at 2.2.2
Date: Thu, 01 Feb 2018 15:25:33 +0000
Message-ID: <33787.rc165389315@nixpkgs.nixlore.dev>
In-Reply-To: <33787.patch.bcba3752f365@nixpkgs.nixlore.dev>
References: <33787@nixpkgs.nixlore.dev> <33787.patch.bcba3752f365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33787#discussion_r165389315
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/digitalbitbox/default.nix b/pkgs/applications/misc/digitalbitbox/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +  '';
> +
> +  hardeningDisable = [
> +    "format"
> +  ];
> +
> +  installPhase = ''
> +    make install

Consider also using the default installPhase (which is `make install`) and add additional stuff with `postInstall`. I'm not exactly sure on this though.
