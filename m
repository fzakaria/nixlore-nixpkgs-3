From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: include dylibs for darwin build
Date: Thu, 06 Apr 2017 17:09:36 +0000
Message-ID: <24637.rc110216575@nixpkgs.nixlore.dev>
In-Reply-To: <24637.rc109780242@nixpkgs.nixlore.dev>
References: <24637@nixpkgs.nixlore.dev> <24637.rc109780242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24637#discussion_r110216575
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/builder.sh b/pkgs/development/compilers/gcc/builder.sh
> @@ -251,6 +253,16 @@ postInstall() {
>          done
>      fi
>  
> +    if type "install_name_tool"; then

Have not really looked at it, but I still get a cycle when removing the `install_name_tool -id` commands.
