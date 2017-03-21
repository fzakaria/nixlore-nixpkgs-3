From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix GTK dependencies in wrappers
Date: Tue, 21 Mar 2017 12:47:33 +0000
Message-ID: <24133.rc107144387@nixpkgs.nixlore.dev>
In-Reply-To: <24133.rc107008210@nixpkgs.nixlore.dev>
References: <24133@nixpkgs.nixlore.dev> <24133.rc107008210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24133#discussion_r107144387
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kde/wrapper.nix b/pkgs/build-support/kde/wrapper.nix
> @@ -47,10 +47,11 @@ stdenv.mkDerivation {
>                      --argv0 '"$0"' \
>                      --suffix PATH : "$env/bin" \
>                      --prefix XDG_CONFIG_DIRS : "$env/etc/xdg" \
> -                    --prefix XDG_DATA_DIRS : "$env/share" \
> +                    --prefix XDG_DATA_DIRS : "$env/share:${gtk3}/share/gsettings-schemas/${gtk3.name}" \

Isn't `gtk3` = `gtk3.out` (we don't have `bin` for `gtk3`)?
