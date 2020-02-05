From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: gettext: refactor and split in multiple packages
Date: Wed, 05 Feb 2020 22:44:14 +0000
Message-ID: <79171.rc375550204@nixpkgs.nixlore.dev>
In-Reply-To: <79171.rc375549239@nixpkgs.nixlore.dev>
References: <79171@nixpkgs.nixlore.dev> <79171.rc375549239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79171#discussion_r375550204
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gettext-tools/default.nix b/pkgs/development/tools/gettext-tools/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +    maintainers = with maintainers; [ zimbatm vrthra ];
> +    license = licenses.gpl3Plus;
> +    platforms = platforms.all;
> +  };
> +}
> +
> +// stdenv.lib.optionalAttrs stdenv.isDarwin {
> +  makeFlags = [ "CFLAGS=-D_FORTIFY_SOURCE=0" ];

Make we can try to let ofborg build this with the line commented to see if it still necessary  (introduced [7 years ago](https://github.com/lsix/nixpkgs/commit/961c2fe7c3cb5410b747c258bc29328c0433a264)).
