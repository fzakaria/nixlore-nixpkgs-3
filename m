From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdeflate: init at 1.1
Date: Tue, 25 Dec 2018 13:19:25 +0000
Message-ID: <52832.rc243908896@nixpkgs.nixlore.dev>
In-Reply-To: <52832.patch.10fb70da300a@nixpkgs.nixlore.dev>
References: <52832@nixpkgs.nixlore.dev> <52832.patch.10fb70da300a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52832#discussion_r243908896
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdeflate/default.nix b/pkgs/development/libraries/libdeflate/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    owner = "ebiggers";
> +    repo = "libdeflate";
> +    rev = "v${version}";
> +    sha256 = "1wqxwza6rwmhrsy9sw86pdcd0w742gbzsy9qxnq6kk59m6h1dbsb";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace Makefile --replace /usr $out

I have asked upstream to make `/usr` configurable in https://github.com/ebiggers/libdeflate/pull/38
