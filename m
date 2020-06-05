From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sway-contrib: init with grimshot and inactive-windows-transparency
Date: Fri, 05 Jun 2020 21:55:59 +0000
Message-ID: <88577.rc436181439@nixpkgs.nixlore.dev>
In-Reply-To: <88577.rc436126853@nixpkgs.nixlore.dev>
References: <88577@nixpkgs.nixlore.dev> <88577.rc436126853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88577#discussion_r436181439
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/contrib.nix b/pkgs/applications/window-managers/sway/contrib.nix
> @@ -0,0 +1,98 @@
> [...]
> +        ] }"
> +  '';
> +
> +  doCheck = true;
> +
> +  checkPhase = ''
> +    # check always returns 0?
> +    if [[ $($out/bin/grimshot check | grep "NOT FOUND") ]]; then false; fi

Yes, it should always return 0: https://github.com/swaywm/sway/blob/master/contrib/grimshot#L111 (the last command before is [echo](https://github.com/swaywm/sway/blob/master/contrib/grimshot#L87) -> always zero).
