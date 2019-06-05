From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpssh: init at 1.3.3
Date: Wed, 05 Jun 2019 09:31:38 +0000
Message-ID: <62662.rc290654358@nixpkgs.nixlore.dev>
In-Reply-To: <62662.patch.e6980dce6d64@nixpkgs.nixlore.dev>
References: <62662@nixpkgs.nixlore.dev> <62662.patch.e6980dce6d64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62662#discussion_r290654358
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mpssh/default.nix b/pkgs/tools/networking/mpssh/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace Makefile --replace /usr/local $out
> +    substituteInPlace Makefile --replace "-o root" ""
> +    '';
> +
> +  makeFlags = "CC=cc LD=cc BIN=$(out)/bin SSHPATH=${openssh}/bin/ssh SCPPATH=${openssh}/bin/scp";
> +
> +  meta = {

It is usually nicer to use `with stdenv.lib` here, so that it does not need to be repeated in `meta`.
