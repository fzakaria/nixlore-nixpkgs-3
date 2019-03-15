From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modemmanager: 1.7.990 -> 1.10.0
Date: Fri, 15 Mar 2019 12:36:33 +0000
Message-ID: <57689.rc265962625@nixpkgs.nixlore.dev>
In-Reply-To: <57689.patch.cb962e829cc9@nixpkgs.nixlore.dev>
References: <57689@nixpkgs.nixlore.dev> <57689.patch.cb962e829cc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57689#discussion_r265962625
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/modem-manager/default.nix b/pkgs/tools/networking/modem-manager/default.nix
> @@ -1,38 +1,37 @@
> [...]
>      "--localstatedir=/var"
> -    "--with-suspend-resume=systemd"
> +    "--with-systemd-suspend-resume"
> +    "--with-systemd-journal"
>    ];
>  
> -  installFlags = [ "DESTDIR=\${out}" ];
> +  installFlags = [ "DESTDIR=${placeholder ''out''}" ];

We would want to avoid this as described in https://github.com/NixOS/nixpkgs/pull/51382#issuecomment-443504896 (even if we keep the wrong service name for now).
