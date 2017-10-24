From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] theft: init at 0.4.3
Date: Tue, 24 Oct 2017 15:00:36 +0000
Message-ID: <30568.rc146589675@nixpkgs.nixlore.dev>
In-Reply-To: <30568.patch.5e21db46dfe5@nixpkgs.nixlore.dev>
References: <30568@nixpkgs.nixlore.dev> <30568.patch.5e21db46dfe5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30568#discussion_r146589675
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/theft/default.nix b/pkgs/development/libraries/theft/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  doCheck = true;
> +  checkTarget = "test";
> +  
> +  installFlags = [ "PREFIX=$(out)" ];
> +  postInstall = ''
> +      install -m644 vendor/greatest.h $out/include/
> +    '';

indentation is off here
