From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmdk: init at 1.4.1
Date: Sun, 05 Aug 2018 13:49:24 +0000
Message-ID: <44485.rc207737286@nixpkgs.nixlore.dev>
In-Reply-To: <44485.patch.95c81c4ebe22@nixpkgs.nixlore.dev>
References: <44485@nixpkgs.nixlore.dev> <44485.patch.95c81c4ebe22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44485#discussion_r207737286
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pmdk/default.nix b/pkgs/development/libraries/pmdk/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +       preBuild = ''
> +            substituteInPlace Makefile --replace /usr /
> +            makeFlagsArray=(INSTALL=install prefix=$out)
> +           '';
> +
> +       meta = {
> +            description = "Persistance memory programming";

maybe you meant "persistent" instead of "persistance" ?
