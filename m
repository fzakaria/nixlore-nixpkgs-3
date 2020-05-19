From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gambit: disable use of poll() on Darwin
Date: Tue, 19 May 2020 13:28:31 +0000
Message-ID: <88113.rc427301658@nixpkgs.nixlore.dev>
In-Reply-To: <88113.patch.4f92c8d21934@nixpkgs.nixlore.dev>
References: <88113@nixpkgs.nixlore.dev> <88113.patch.4f92c8d21934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88113#discussion_r427301658
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gambit/build.nix b/pkgs/development/compilers/gambit/build.nix
> @@ -57,7 +56,7 @@ gccStdenv.mkDerivation rec {
>      # "--enable-coverage"
>      # "--enable-inline-jumps"
>      # "--enable-char-size=1" # default is 4
> -  ];
> +  ] ++ lib.optional (!gccStdenv.isDarwin) "--enable-poll";

Maybe also add the reason for disabling this.
