From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boringtun: init at 20190407
Date: Fri, 12 Apr 2019 19:21:04 +0000
Message-ID: <59345.rc275033988@nixpkgs.nixlore.dev>
In-Reply-To: <59345.patch.6ad4a95654cb@nixpkgs.nixlore.dev>
References: <59345@nixpkgs.nixlore.dev> <59345.patch.6ad4a95654cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59345#discussion_r275033988
X-GitHub-Login: markuskowa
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

Please set the maintainer field.
