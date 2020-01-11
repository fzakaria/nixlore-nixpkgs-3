From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luckybackup: init at 0.5.0
Date: Sat, 11 Jan 2020 14:08:54 +0000
Message-ID: <76682.rc365523325@nixpkgs.nixlore.dev>
In-Reply-To: <76682.patch.7c4f84555148@nixpkgs.nixlore.dev>
References: <76682@nixpkgs.nixlore.dev> <76682.patch.7c4f84555148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76682#discussion_r365523325
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/luckybackup/default.nix b/pkgs/tools/backup/luckybackup/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  buildInputs = [ pkgconfig libtool rsync ssh ];
> +
> +  nativeBuildInputs = [ qmake ];
> +  
> +  prePatch = ''
> +    for File in luckybackup.pro menu/luckybackup-pkexec \
> +                menu/luckybackup-su.desktop menu/luckybackup.desktop \

Please be consistent with spacing. I think 4 spaces from the prior line would be appropriate here.
