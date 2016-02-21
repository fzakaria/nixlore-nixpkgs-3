From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildEnv silently ignore the mime files of packages
Date: Sun, 21 Feb 2016 04:16:36 +0000
Message-ID: <13134.c186737617@nixpkgs.nixlore.dev>
In-Reply-To: <13134@nixpkgs.nixlore.dev>
References: <13134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13134#issuecomment-186737617
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iyzsong When was #9622 supposedly fixed? It looks like last year, and I've definitely updated since then. I don't think this is that, though. And besides, my package is installed with the [method documented to keep multiple packages up to date at once](https://nixos.org/wiki/Howto_keep_multiple_packages_up_to_date_at_once) rather than systemPackages, at least at the moment.

It looks to me like the symlinks are created in a determinant manner. Like, when there is more than one package that supplies a path, which gets precedence? For instance, why does keepassx get `~/.nix-profile/share/mime` for me?
