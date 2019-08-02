From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] verilog: 2019.03.27 -> 2019.08.1
Date: Fri, 02 Aug 2019 08:05:23 +0000
Message-ID: <65730.rc310023391@nixpkgs.nixlore.dev>
In-Reply-To: <65730.patch.9c50ec61895e@nixpkgs.nixlore.dev>
References: <65730@nixpkgs.nixlore.dev> <65730.patch.9c50ec61895e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65730#discussion_r310023391
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/verilog/default.nix b/pkgs/applications/science/electronics/verilog/default.nix
> @@ -1,31 +1,40 @@
> [...]
>      chmod +x $PWD/autoconf.sh
>      $PWD/autoconf.sh
>    '';
>  
> -  buildInputs = [ autoconf gperf flex bison ];
> +  nativeBuildInputs = [ autoconf ];
> +
> +  buildInputs = [ gperf flex bison readline ncurses bzip2 zlib ];

Move `gperf`, `flex` and `bison` to `nativeBuildInputs` as well.
