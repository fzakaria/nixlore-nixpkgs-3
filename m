From: "wavewave" <wavewave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ogdf: init at 2020.02
Date: Tue, 18 Feb 2020 19:33:47 +0000
Message-ID: <80143.rc380889192@nixpkgs.nixlore.dev>
In-Reply-To: <80143.rc379838733@nixpkgs.nixlore.dev>
References: <80143@nixpkgs.nixlore.dev> <80143.rc379838733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80143#discussion_r380889192
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ogdf/default.nix b/pkgs/development/libraries/ogdf/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    repo = "ogdf";
> +    rev = "be4452b6c36575d11a04d5bb1b362edeb8173eaa";
> +    sha256 = "0drrs8zh1097i5c60z9g658vs9k1iinkav8crlwk722ihfm1vxqd";
> +  };
> +
> +  hardeningDisable = [ "all" ];
> +  nativeBuildInputs = [ cmake doxygen ];
> +  cmakeFlags = [ "-DOGDF_WARNING_ERRORS=OFF"

thanks for catching this. no reason and i removed it.
