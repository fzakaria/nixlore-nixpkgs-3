From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krop: install desktop file
Date: Sun, 10 May 2020 21:13:08 +0000
Message-ID: <87282.rc422701214@nixpkgs.nixlore.dev>
In-Reply-To: <87282.rc422697217@nixpkgs.nixlore.dev>
References: <87282@nixpkgs.nixlore.dev> <87282.rc422697217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87282#discussion_r422701214
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/krop/default.nix b/pkgs/applications/graphics/krop/default.nix
> @@ -24,6 +24,10 @@ python3Packages.buildPythonApplication rec {
>     "\${qtWrapperArgs[@]}"
>    ];
>  
> +  postInstall = ''
> +    install -Dt $out/share/applications krop.desktop

Done.
