From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpssh: init at 1.3.3
Date: Wed, 05 Jun 2019 03:14:26 +0000
Message-ID: <62662.rc290568550@nixpkgs.nixlore.dev>
In-Reply-To: <62662.patch.e6980dce6d64@nixpkgs.nixlore.dev>
References: <62662@nixpkgs.nixlore.dev> <62662.patch.e6980dce6d64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62662#discussion_r290568550
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mpssh/default.nix b/pkgs/tools/networking/mpssh/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  buildInputs = [ openssh which];
> +
> +  postPatch = ''
> +    substituteInPlace Makefile --replace /usr/local $out
> +    substituteInPlace Makefile --replace "-o root" ""
> +    '';
> +  buildPhase = "make CC=$CC LD=$CC BIN=$out/bin";

What about utilizing `makeFlags` instead of the custom `buildPhase`?
