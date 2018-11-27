From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Tue, 27 Nov 2018 17:59:19 +0000
Message-ID: <44086.rc236779747@nixpkgs.nixlore.dev>
In-Reply-To: <44086.rc236715690@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev> <44086.rc236715690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r236779747
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless/default.nix b/pkgs/applications/office/paperless/default.nix
> @@ -0,0 +1,222 @@
> [...]
> +
> +      # Remove command arguments for pytest_xdist, which is broken in nixpkgs
> +      chmod +w $srcDir/setup.cfg
> +      sed -i 's/ -n auto//' $srcDir/setup.cfg
> +
> +      ### Compile
> +
> +      ${python}/bin/python -m compileall $srcDir

Done.
