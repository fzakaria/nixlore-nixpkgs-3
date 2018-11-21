From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mididings package
Date: Wed, 21 Nov 2018 23:42:55 +0000
Message-ID: <50898.rc235567851@nixpkgs.nixlore.dev>
In-Reply-To: <50898.patch.32a47646a2c7@nixpkgs.nixlore.dev>
References: <50898@nixpkgs.nixlore.dev> <50898.patch.32a47646a2c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50898#discussion_r235567851
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mididings/0001-add-boost-suffix.patch b/pkgs/development/python-modules/mididings/0001-add-boost-suffix.patch
> @@ -0,0 +1,25 @@
> [...]
> +     Try to figure out the correct boost library name (with or without "-mt"
> +     suffix, or with any of the given additional suffixes).
> +     """
> +-    for suffix in add_suffixes + ['', '-mt']:
> ++    for suffix in add_suffixes + ['', '-mt', '36']:
> +         for libdir in lib_dirs():
> +             for ext in ['so'] + ['dylib'] * (sys.platform == 'darwin'):
> +                 libname = 'lib%s%s.%s' % (name, suffix, ext)

It is interesting that there is no symlink without the version suffix.
