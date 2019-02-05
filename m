From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinycdb: init at 0.7.8
Date: Tue, 05 Feb 2019 22:32:09 +0000
Message-ID: <55279.rc254073599@nixpkgs.nixlore.dev>
In-Reply-To: <55279.rc254069508@nixpkgs.nixlore.dev>
References: <55279@nixpkgs.nixlore.dev> <55279.rc254069508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55279#discussion_r254073599
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tinycdb/default.nix b/pkgs/development/libraries/tinycdb/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    url = "http://www.corpit.ru/mjt/tinycdb/${name}.tar.gz";
> +    sha256 = "0g6n1rr3lvyqc85g6z44lw9ih58f2k1i3v18yxlqvnla5m1qyrsh";
> +  };
> +
> +  meta = with lib; {
> +
> +    description = "utility to manipulate constant databases (cdb)";
> +    outputsToInstall = outputs;

yes but you are not supposed to install libraries with nix: https://nixos.wiki/wiki/FAQ/I_installed_a_library_but_my_compiler_is_not_finding_it._Why%3F
