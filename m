From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epsxe: init at 2.0.5
Date: Tue, 26 Sep 2017 18:58:59 +0000
Message-ID: <29810.rc141152050@nixpkgs.nixlore.dev>
In-Reply-To: <29810.rc141151773@nixpkgs.nixlore.dev>
References: <29810@nixpkgs.nixlore.dev> <29810.rc141151773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29810#discussion_r141152050
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/epsxe/default.nix b/pkgs/misc/emulators/epsxe/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    stdenv.cc.cc.lib
> +    zlib
> +  ];
> +
> +  dontStrip = true;
> +  
> +  installPhase = ''
> +    mv epsxe_* epsxe || true

On i686-linux, the executable is already called `epsxe`. I probably could change this to `mv epsxe* epsxe`.
