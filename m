From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] indicator-application-gtk3: 12.10.0 -> 12.10.1
Date: Wed, 15 Aug 2018 13:50:31 +0000
Message-ID: <45052.rc210274595@nixpkgs.nixlore.dev>
In-Reply-To: <45052.rc210271094@nixpkgs.nixlore.dev>
References: <45052@nixpkgs.nixlore.dev> <45052.rc210271094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45052#discussion_r210274595
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/indicator-application/gtk3.nix b/pkgs/development/libraries/indicator-application/gtk3.nix
> @@ -1,39 +1,30 @@
> [...]
> +  src = fetchbzr {
> +    url = "https://code.launchpad.net/~indicator-applet-developers/${pname}/trunk.17.04";
> +    rev = "260";
> +    sha256 = "1f0jdyqqb5g86zdpbcyn16x94yjigsfiv2kf73dvni5rp1vafbq1";
>    };
>  
> -  nativeBuildInputs = [ pkgconfig autoconf ];
> +  nativeBuildInputs = [ pkgconfig systemd autoreconfHook ];

But should not it be in `buildInputs` instead of `nativeBuildInputs`?
