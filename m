From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.cinnamon-settings-daemon: init at 4.4.0
Date: Tue, 21 Jan 2020 01:22:47 +0000
Message-ID: <78144.rc368775126@nixpkgs.nixlore.dev>
In-Reply-To: <78144.patch.2e2b4d39fc33@nixpkgs.nixlore.dev>
References: <78144@nixpkgs.nixlore.dev> <78144.patch.2e2b4d39fc33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78144#discussion_r368775126
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cinnamon-settings-daemon/default.nix b/pkgs/desktops/cinnamon/cinnamon-settings-daemon/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +    rev = version;
> +    sha256 = "1h74d68a7hx85vv6ak26b85jq0wr56ps9rzfvqsnxwk81zxw2n7q";
> +  };
> +
> +  NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0"; # TODO: https://github.com/NixOS/nixpkgs/issues/36468
> +
> +  buildInputs = [
> +    autoconf-archive

I doubt this can be linked against, and should be native
