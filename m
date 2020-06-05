From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sway-contrib: init with grimshot and inactive-windows-transparency
Date: Fri, 05 Jun 2020 19:41:23 +0000
Message-ID: <88577.rc436126853@nixpkgs.nixlore.dev>
In-Reply-To: <88577.patch.1db748ef6aa4@nixpkgs.nixlore.dev>
References: <88577@nixpkgs.nixlore.dev> <88577.patch.1db748ef6aa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88577#discussion_r436126853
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

Is this an open TODO? (Questionmark in the comment)
