From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: include dylibs for darwin build
Date: Tue, 04 Apr 2017 21:19:56 +0000
Message-ID: <24637.rc109780242@nixpkgs.nixlore.dev>
In-Reply-To: <24637.patch.9896cf102896@nixpkgs.nixlore.dev>
References: <24637@nixpkgs.nixlore.dev> <24637.patch.9896cf102896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24637#discussion_r109780242
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/builder.sh b/pkgs/development/compilers/gcc/builder.sh
> @@ -251,6 +253,16 @@ postInstall() {
>          done
>      fi
>  
> +    if type "install_name_tool"; then

Is this still necessary if you get the install name right the first time above?
