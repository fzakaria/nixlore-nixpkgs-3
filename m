From: "dawidsowa" <dawidsowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kcc: init at 5.5.1
Date: Wed, 28 Aug 2019 23:53:48 +0000
Message-ID: <67617.rc318838639@nixpkgs.nixlore.dev>
In-Reply-To: <67617.rc318835787@nixpkgs.nixlore.dev>
References: <67617@nixpkgs.nixlore.dev> <67617.rc318835787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67617#discussion_r318838639
X-GitHub-Login: dawidsowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/kcc/default.nix b/pkgs/applications/graphics/kcc/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    pyqt5
> +    psutil
> +    python-slugify
> +    raven
> +  ];
> +
> +  postFixup =  ''
> +    wrapProgram $out/bin/kcc "''${qtWrapperArgs[@]}"\

Without it I get `--prefix: command not found` error
