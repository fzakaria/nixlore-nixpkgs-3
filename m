From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kcc: init at 5.5.1
Date: Wed, 28 Aug 2019 23:59:29 +0000
Message-ID: <67617.rc318839712@nixpkgs.nixlore.dev>
In-Reply-To: <67617.rc318835787@nixpkgs.nixlore.dev>
References: <67617@nixpkgs.nixlore.dev> <67617.rc318835787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67617#discussion_r318839712
X-GitHub-Login: jonringer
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

right, but if we ever do `kcc = libsForQt5.callPackage ../applications/graphics/kcc { archiveSupport = false; };` then we will probably get an error because it was expecting another line.
You might be able to get rid of both backslashes. I think what is happening is that the this backlash isn't actually doing continuing the line because of how whitespace is trimmed when using lines (double single quote).
