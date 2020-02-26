From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-import-id: init at 5.8
Date: Wed, 26 Feb 2020 12:16:59 +0000
Message-ID: <81028.rc384455723@nixpkgs.nixlore.dev>
In-Reply-To: <81028.rc384450878@nixpkgs.nixlore.dev>
References: <81028@nixpkgs.nixlore.dev> <81028.rc384450878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81028#discussion_r384455723
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/ssh-import-id/default.nix b/pkgs/tools/admin/ssh-import-id/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [
> +    makeWrapper
> +  ];
> +
> +  # handlers require main bin, main bin requires handlers
> +  makeWrapperArgs = [ "--prefix" ":" "$out/bin:${stdenv.lib.makeBinPath extraHandlers}" ];

Ok, added. Still need makeWrapperArgs for $out/bin tho
