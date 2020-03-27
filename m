From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ion: 1.0.5 -> unstable-2020-03-22 and fix build
Date: Fri, 27 Mar 2020 23:38:30 +0000
Message-ID: <83542.rc399583891@nixpkgs.nixlore.dev>
In-Reply-To: <83542.patch.16cdff0711dc@nixpkgs.nixlore.dev>
References: <83542@nixpkgs.nixlore.dev> <83542.patch.16cdff0711dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83542#discussion_r399583891
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/ion/default.nix b/pkgs/shells/ion/default.nix
> @@ -4,26 +4,23 @@ with rustPlatform;
> [...]
> -    homepage = https://github.com/redox-os/ion;
> +    homepage = "https://gitlab.redox-os.org/redox-os/ion";
>      license = licenses.mit;
>      maintainers = with maintainers; [ dywedir ];
>      platforms = platforms.all;
> -    # This has not had a release since 2017, and no longer compiles with the
> -    # latest Rust compiler.
> -    broken = false;

This was supposed to say `broken = true;`, but at any rate now it's actually not broken :)
