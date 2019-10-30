From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musl support for polkit, add elogind
Date: Wed, 30 Oct 2019 12:49:44 +0000
Message-ID: <72057.rc340593136@nixpkgs.nixlore.dev>
In-Reply-To: <72057.rc339853486@nixpkgs.nixlore.dev>
References: <72057@nixpkgs.nixlore.dev> <72057.rc339853486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72057#discussion_r340593136
X-GitHub-Login: nh2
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

Is that better?

I thought one purpose (as per nix manual) of `''` quotes is to not have to do so much escaping.
