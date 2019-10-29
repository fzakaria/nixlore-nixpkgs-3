From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musl support for polkit, add elogind
Date: Tue, 29 Oct 2019 00:53:22 +0000
Message-ID: <72057.rc339854507@nixpkgs.nixlore.dev>
In-Reply-To: <72057.patch.1ca49b80cb97@nixpkgs.nixlore.dev>
References: <72057@nixpkgs.nixlore.dev> <72057.patch.1ca49b80cb97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72057#discussion_r339854507
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/elogind/default.nix b/pkgs/applications/misc/elogind/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    "-Dsysconfdir=${placeholder "out"}/etc"
> +  ];
> +
> +  meta = {
> +    homepage = https://github.com/elogind/elogind/releases;
> +    description = ''The systemd project's "logind", extracted to a standalone package'';
> +    platforms = platforms.linux; # probably more
> +    license = licenses.gpl2;

some source file specify a different license https://github.com/elogind/elogind/blob/master/src/journal/journal-send.c#L1
