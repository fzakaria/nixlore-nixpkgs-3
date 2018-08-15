From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] indicator-application-gtk3: 12.10.0 -> 12.10.1
Date: Wed, 15 Aug 2018 11:06:17 +0000
Message-ID: <45052.rc210236290@nixpkgs.nixlore.dev>
In-Reply-To: <45052.patch.3a73518a2877@nixpkgs.nixlore.dev>
References: <45052@nixpkgs.nixlore.dev> <45052.patch.3a73518a2877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45052#discussion_r210236290
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/indicator-application/gtk3.nix b/pkgs/development/libraries/indicator-application/gtk3.nix
> @@ -1,39 +1,36 @@
> [...]
> +  src = fetchbzr {
> +    url = "https://code.launchpad.net/~indicator-applet-developers/${pname}/trunk.17.04";
> +    rev = "260";
> +    sha256 = "1f0jdyqqb5g86zdpbcyn16x94yjigsfiv2kf73dvni5rp1vafbq1";
>    };
>  
> -  nativeBuildInputs = [ pkgconfig autoconf ];
> +  nativeBuildInputs = [ pkgconfig autoreconfHook systemd ];

Is systemd actually a `nativeBuildInput`? If it is used at runtime, it should be a `buildInput`.
