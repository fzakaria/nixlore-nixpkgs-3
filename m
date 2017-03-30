From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] veracrypt: init at 1.19
Date: Thu, 30 Mar 2017 11:55:56 +0000
Message-ID: <24424.rc108906538@nixpkgs.nixlore.dev>
In-Reply-To: <24424.patch.2c81510a1aac@nixpkgs.nixlore.dev>
References: <24424@nixpkgs.nixlore.dev> <24424.patch.2c81510a1aac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24424#discussion_r108906538
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/veracrypt/default.nix b/pkgs/applications/misc/veracrypt/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  unpackPhase =
> +    ''
> +      gunzip -c $src > src.tar
> +      tar xf src.tar
> +      cd Vera*/src
> +    '';
> +
> +  nativeBuildInput = [ pkgconfig ];

Typo: should be `nativeBuildInputs`
