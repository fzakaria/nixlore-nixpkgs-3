From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clinfo: init at 2.2.18.04.06
Date: Wed, 19 Jun 2019 23:37:53 +0000
Message-ID: <62872.rc295565171@nixpkgs.nixlore.dev>
In-Reply-To: <62872.rc293534383@nixpkgs.nixlore.dev>
References: <62872@nixpkgs.nixlore.dev> <62872.rc293534383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62872#discussion_r295565171
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/clinfo/default.nix b/pkgs/tools/system/clinfo/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    sha256 = "f77021a57b3afcdebc73107e2254b95780026a9df9aa4f8db6aff11c03f0ec6c";
> +  };
> +
> +  buildInputs = [ ocl-icd opencl-headers ];
> +
> +  NIX_LDFLAGS = [ "-lOpenCL" ];
> +
> +  installPhase = ''

You can also just pass PREFIX=$(out) in this case, and Make will expand the environment variable $out.
