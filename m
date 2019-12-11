From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dupeguru: init at 4.0.4
Date: Wed, 11 Dec 2019 23:53:24 +0000
Message-ID: <75054.rc356897081@nixpkgs.nixlore.dev>
In-Reply-To: <75054.rc356862903@nixpkgs.nixlore.dev>
References: <75054@nixpkgs.nixlore.dev> <75054.rc356862903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75054#discussion_r356897081
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dupeguru/default.nix b/pkgs/applications/misc/dupeguru/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    wrapQtApp $out/bin/dupeguru
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "dupeGuru is a cross-platform GUI tool to find duplicate files in a system";
> +    homepage = https://github.com/arsenetar/dupeguru;
> +    license = licenses.bsd3;
> +  };

`platforms = platforms.linux;` if you tested it on Linux, `unix` if you can also test it on MacOS.

Generally, when you add a new package, you volunteer to become its maintainer (see `maintainers` entry in https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes). Or you can try finding someone interested in maintaining this in the community.
