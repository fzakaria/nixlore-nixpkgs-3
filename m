From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlitebrowser: 3.10.1 -> 3.11.2
Date: Tue, 14 May 2019 21:00:08 +0000
Message-ID: <61287.rc283998251@nixpkgs.nixlore.dev>
In-Reply-To: <61287.rc283673858@nixpkgs.nixlore.dev>
References: <61287@nixpkgs.nixlore.dev> <61287.rc283673858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61287#discussion_r283998251
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/sqlitebrowser/default.nix b/pkgs/development/tools/database/sqlitebrowser/default.nix
> @@ -1,38 +1,29 @@
> [...]
>    };
>  
> -  buildInputs = [ qtbase qscintilla sqlite ];
> +  buildInputs = [ qtbase sqlite ];
>  
>    nativeBuildInputs = [ cmake antlr qttools ];
>  
> +  cmakeFlags = [ "-DFORCE_INTERNAL_QSCINTILLA=ON" ];

fixed :)
