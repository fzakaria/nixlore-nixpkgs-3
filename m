From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musl support for polkit, add elogind
Date: Thu, 31 Oct 2019 16:42:30 +0000
Message-ID: <72057.rc341247999@nixpkgs.nixlore.dev>
In-Reply-To: <72057.rc339853486@nixpkgs.nixlore.dev>
References: <72057@nixpkgs.nixlore.dev> <72057.rc339853486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72057#discussion_r341247999
X-GitHub-Login: jtojnar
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

I prefer to use English quotes and apostrophes (u+201c, u+201d, u+2019) in  human readable texts, which bypasses the need for escaping altogether.
