From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luckybackup: init at 0.5.0
Date: Mon, 30 Dec 2019 02:47:27 +0000
Message-ID: <76682.rc361888979@nixpkgs.nixlore.dev>
In-Reply-To: <76682.patch.7c4f84555148@nixpkgs.nixlore.dev>
References: <76682@nixpkgs.nixlore.dev> <76682.patch.7c4f84555148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76682#discussion_r361888979
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/luckybackup/default.nix b/pkgs/tools/backup/luckybackup/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +      all data), safe (keeps your data safe by checking all declared directories
> +      before proceeding in any data manipulation ), reliable and fully 
> +      customizable.
> +    '';
> +    homepage = http://luckybackup.sourceforge.net/;
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ AndersonTorres ];
> +    platforms = platforms.unix;

Since the readme states that thsi is mainly developed for linux (apart from the windows port), have you checked whether this builds (and works) on x86_64-darwin? (If not, you can simply use `platforms.linux` here to exclude macOS-targets).
