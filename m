From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat-extras: init at 20200408
Date: Fri, 24 Apr 2020 22:27:02 +0000
Message-ID: <85836.rc414897379@nixpkgs.nixlore.dev>
In-Reply-To: <85836.patch.4a182f9947ff@nixpkgs.nixlore.dev>
References: <85836@nixpkgs.nixlore.dev> <85836.patch.4a182f9947ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85836#discussion_r414897379
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bat-extras/default.nix b/pkgs/tools/misc/bat-extras/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  buildPhase = ''
> +    patchShebangs test.sh
> +    patchShebangs .test-framework/bin/best.sh
> +
> +    chmod u+x .test-framework/lib/print_util.sh
> +    wrapProgram .test-framework/lib/print_util.sh \
> +      --prefix PATH : "${ncurses}/bin" \

This seems wrong. This is a library file that's sourced, not an executable. Wrapping it like this means the act of sourcing it will modify the path. Instead we should make `${ncurses}/bin` available either in a wrapper of `.test-framework/bin/best.sh`, or of `test.sh` itself, or just globally during the build.
