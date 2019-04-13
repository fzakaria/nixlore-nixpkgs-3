From: "xrelkd" <xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boringtun: init at 20190407
Date: Sat, 13 Apr 2019 02:48:14 +0000
Message-ID: <59345.rc275102278@nixpkgs.nixlore.dev>
In-Reply-To: <59345.rc275033988@nixpkgs.nixlore.dev>
References: <59345@nixpkgs.nixlore.dev> <59345.rc275033988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59345#discussion_r275102278
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/boringtun/default.nix b/pkgs/tools/networking/boringtun/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  # lacking a new line in file ".cargo/config",
> +  # we append a new line to the end of file.
> +  preConfigure = "echo '' >> .cargo/config";
> +
> +  # Testing this project requires sudo, Docker and network access, etc.
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {

The maintainer field is updated.
