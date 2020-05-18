From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jamulus: init at 3.5.3
Date: Mon, 18 May 2020 21:57:02 +0000
Message-ID: <87914.rc426914875@nixpkgs.nixlore.dev>
In-Reply-To: <87914.rc426266039@nixpkgs.nixlore.dev>
References: <87914@nixpkgs.nixlore.dev> <87914.rc426266039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87914#discussion_r426914875
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/jamulus/default.nix b/pkgs/applications/audio/jamulus/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  buildPhase = ''
> +    make clean
> +    make
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin

Maybe try `$$PREFIX` like in the PR fix above, or `$$(out)`. Hopefully, then qmake will be able to see that it is absolute and not concatenate.
