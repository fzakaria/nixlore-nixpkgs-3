From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slstatus: init at unstable-2018-03-28
Date: Sat, 24 Mar 2018 17:03:55 +0000
Message-ID: <37706.rc176914365@nixpkgs.nixlore.dev>
In-Reply-To: <37706.patch.f51e6696eb63@nixpkgs.nixlore.dev>
References: <37706@nixpkgs.nixlore.dev> <37706.patch.f51e6696eb63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37706#discussion_r176914365
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/slstatus/default.nix b/pkgs/applications/misc/slstatus/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  configFile = optionalString (conf!=null) (writeText "config.def.h" conf);
> +  preBuild = optionalString (conf!=null) "cp ${configFile} config.def.h";
> +
> +  nativeBuildInputs = [ pkgconfig ];
> +  buildInputs = [ libX11 ];
> +
> +  installPhase = "make install PREFIX=$out";

You can remove this line and instead use `installFlags = [ "PREFIX=$(out)" ]`
