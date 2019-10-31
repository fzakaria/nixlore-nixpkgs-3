From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musl support for polkit, add elogind
Date: Thu, 31 Oct 2019 16:55:49 +0000
Message-ID: <72057.rc341254952@nixpkgs.nixlore.dev>
In-Reply-To: <72057.rc339853486@nixpkgs.nixlore.dev>
References: <72057@nixpkgs.nixlore.dev> <72057.rc339853486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72057#discussion_r341254952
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

> Is that in the nix manual?

Yes here:

> Indented strings are primarily useful in that they allow multi-line string literals to follow the indentation of the enclosing Nix expression, and that _less escaping is typically necessary for strings representing languages such as shell scripts and configuration files because '' is much less common than "_.

For what it's worth, I just copied the description verbatim from the Github repo description on https://github.com/elogind/elogind and using `''` made it possible to do that without having to mess with the description.
