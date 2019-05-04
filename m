From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fluent-bit: init at 1.0.6
Date: Sat, 04 May 2019 03:40:37 +0000
Message-ID: <60887.rc280967876@nixpkgs.nixlore.dev>
In-Reply-To: <60887.patch.361c26316479@nixpkgs.nixlore.dev>
References: <60887@nixpkgs.nixlore.dev> <60887.patch.361c26316479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60887#discussion_r280967876
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fluent-bit/default.nix b/pkgs/tools/misc/fluent-bit/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    url = https://github.com/fluent/fluent-bit;
> +    sha256 = "0rmdbrhhrim80d0hwbz56d5f8rypm6h62ks3xnr0b4w987w10653";
> +    rev = "8cc3a1887c3fcd6dd95a4a475fb213a0e399c222";
> +  };
> +  name = "fluentbit";
> +  version = "1.0.6";
> +  buildInputs = [ cmake ];
> +  builder = ./builder.sh;

I'm not seeing a specific reason you need your own builder so you can remove this and the default will take care of it for you.
