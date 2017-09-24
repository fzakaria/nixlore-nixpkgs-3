From: "DIzFer" <DIzFer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latte dock: 0.6.0 -> 0.7.1
Date: Sun, 24 Sep 2017 14:57:56 +0000
Message-ID: <29730.rc140658616@nixpkgs.nixlore.dev>
In-Reply-To: <29730.rc140658472@nixpkgs.nixlore.dev>
References: <29730@nixpkgs.nixlore.dev> <29730.rc140658472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29730#discussion_r140658616
X-GitHub-Login: DIzFer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/latte-dock/default.nix b/pkgs/applications/misc/latte-dock/default.nix
> @@ -10,13 +10,15 @@ mkDerivation {
> [...]
> -    sha256 = "1967hx4lavy96vvik8d5m2c6ycd2mlf9cmhrv40zr0784ni0ikyv";
> +    sha256 = "0vdmsjj1qqlzz26mznb56znv5x7akbvw65ybbzakclp4q1xrsrm2";
>    };
>  
> -  buildInputs = [ plasma-framework xorg.libpthreadstubs xorg.libXdmcp ];
> +  buildInputs = [ plasma-framework xorg.libpthreadstubs xorg.libXdmcp xorg.libSM ];
> +
> +  #  cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Debug" ];

Also, I'm probably messing something up with the differences between buildInputs and nativeBuildInputs :(
