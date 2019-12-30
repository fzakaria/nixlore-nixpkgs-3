From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luckybackup: init at 0.5.0
Date: Mon, 30 Dec 2019 02:45:54 +0000
Message-ID: <76682.rc361888850@nixpkgs.nixlore.dev>
In-Reply-To: <76682.patch.7c4f84555148@nixpkgs.nixlore.dev>
References: <76682@nixpkgs.nixlore.dev> <76682.patch.7c4f84555148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76682#discussion_r361888850
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2926,6 +2926,11 @@ in
>  
>    epubcheck = callPackage ../tools/text/epubcheck { };
>  
> +  luckybackup = callPackage ../tools/backup/luckybackup {
> +    inherit (qt5) qmake;

Please use `libsForQt5.callPackage` here. That makes it way easier to add further qt5 deps in the future if needed :)
