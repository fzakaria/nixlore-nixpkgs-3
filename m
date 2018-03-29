From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slstatus: init at unstable-2018-03-28
Date: Thu, 29 Mar 2018 09:15:17 +0000
Message-ID: <37706.rc177997334@nixpkgs.nixlore.dev>
In-Reply-To: <37706.rc176914365@nixpkgs.nixlore.dev>
References: <37706@nixpkgs.nixlore.dev> <37706.rc176914365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37706#discussion_r177997334
X-GitHub-Login: oxzi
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

Thanks and please excuse my late reply.
