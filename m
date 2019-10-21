From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grip-0.8: indexed grip
Date: Mon, 21 Oct 2019 00:20:54 +0000
Message-ID: <60182.rc336807705@nixpkgs.nixlore.dev>
In-Reply-To: <60182.r304290412@nixpkgs.nixlore.dev>
References: <60182@nixpkgs.nixlore.dev> <60182.r304290412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60182#discussion_r336807705
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/grip/default.nix b/pkgs/tools/text/grip/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    sha256 = "0bkqarylgzhis6fpj48qbifcd6a26cgnq8784hgnm707rq9kb0rx";
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig cmake ];
> +
> +  buildInputs = [ boost ];
> +
> +  enableParallelBuilding = true;

This is not needed as it is already implied when you use `cmake`.
