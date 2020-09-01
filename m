From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epgstation: init at 1.7.4
Date: Tue, 01 Sep 2020 17:00:58 +0000
Message-ID: <49413.rc481297317@nixpkgs.nixlore.dev>
In-Reply-To: <49413.rc481246268@nixpkgs.nixlore.dev>
References: <49413@nixpkgs.nixlore.dev> <49413.rc481246268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49413#discussion_r481297317
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/epgstation/default.nix b/pkgs/applications/video/epgstation/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +     --prefix PATH : ${stdenv.lib.makeBinPath runtimeDeps}
> +
> +    popd
> +  '';
> +
> +  meta = with stdenv.lib; drv.meta // {
> +    maintainers = with maintainers; [ midchildan ];
> +    broken = false; # nodePackages.epgstation is purposefully marked as broken

This is done to ensure that the `epgstation` package can share npm packages with the rest of nixpkgs while still allowing us to heavily customize the build. And most importantly, this technique enables `epgstation` to use `devDependencies` without affecting other node packages.
