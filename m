From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autossh: fix for cross compilation
Date: Sun, 17 Mar 2019 20:46:38 +0000
Message-ID: <57825.rc266258222@nixpkgs.nixlore.dev>
In-Reply-To: <57825.rc266258047@nixpkgs.nixlore.dev>
References: <57825@nixpkgs.nixlore.dev> <57825.rc266258047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57825#discussion_r266258222
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/autossh/default.nix b/pkgs/tools/networking/autossh/default.nix
> @@ -2,14 +2,19 @@
> [...]
>    };
> -  
> -  buildInputs = [ openssh ];
> -  
> +
> +  preConfigure = ''
> +    export ac_cv_func_malloc_0_nonnull=yes
> +    export ac_cv_func_realloc_0_nonnull=yes

A safer solution is to just define `rpl_malloc` and `rpl_realloc`.
