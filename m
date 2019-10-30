From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musl support for polkit, add elogind
Date: Wed, 30 Oct 2019 13:10:27 +0000
Message-ID: <72057.rc340602372@nixpkgs.nixlore.dev>
In-Reply-To: <72057.rc339853486@nixpkgs.nixlore.dev>
References: <72057@nixpkgs.nixlore.dev> <72057.rc339853486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72057#discussion_r340602372
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/elogind/default.nix b/pkgs/applications/misc/elogind/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +  mesonFlags = [
> +    "-Drootprefix=${placeholder "out"}"
> +    "-Dsysconfdir=${placeholder "out"}/etc"
> +  ];
> +
> +  meta = {
> +    homepage = https://github.com/elogind/elogind/releases;
> +    description = ''The systemd project's "logind", extracted to a standalone package'';

Is that in the nix manual? I just think it's weird to use when it isn't multi-line, perhaps it's just my style preference.
