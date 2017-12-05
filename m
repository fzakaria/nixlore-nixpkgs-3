From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcal: init at 4.1
Date: Tue, 05 Dec 2017 22:16:26 +0000
Message-ID: <32255.rc155092491@nixpkgs.nixlore.dev>
In-Reply-To: <32255.rc154509508@nixpkgs.nixlore.dev>
References: <32255@nixpkgs.nixlore.dev> <32255.rc154509508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32255#discussion_r155092491
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gcal/default.nix b/pkgs/applications/misc/gcal/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchurl {
> +    url = "https://ftp.gnu.org/gnu/gcal/${name}.tar.xz";
> +    sha256 = "1av11zkfirbixn05hyq4xvilin0ncddfjqzc4zd9pviyp506rdci";
> +  };
> +
> +  enableParallelBuilding = true;
> +
> +  buildInputs = [ ncurses perl less ];

> Does the build need perl and less?

Not necessarily. It works without them.

I do not know exactly why `perl` is checked at configuration time.

`less` is used as a default pager. But there are other ways of using a pager, described in the [manual](https://www.gnu.org/software/gcal/manual/gcal.html). Just look at the `--pager` option. For instance setting the environment variable `PAGER`.
