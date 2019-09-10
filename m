From: "jmillerpdt" <jmillerpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnnl: init at 1.0.2
Date: Tue, 10 Sep 2019 16:29:54 +0000
Message-ID: <68014.rc322844174@nixpkgs.nixlore.dev>
In-Reply-To: <68014.patch.533af7346088@nixpkgs.nixlore.dev>
References: <68014@nixpkgs.nixlore.dev> <68014.patch.533af7346088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68014#discussion_r322844174
X-GitHub-Login: jmillerpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dnnl/default.nix b/pkgs/development/libraries/dnnl/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  outputs = [ "out" "dev" "doc" ];
> +  patches = [ (substituteAll {
> +    src = ./bash-to-sh.patch;
> +    inherit bash;
> +  }) ];
> +
> +  nativeBuildInputs = [ cmake ];
> +

Thanks for adding this module.  In order to optionally allow Intel MKL, you'd add `mkl ? null` on line 1 then add this:

`buildInputs = lib.optionals (mkl != null) [ mkl ];`

MKL will be available if the license allows it, and defaulting to `null` will allow it to bypass if not enabled (e.g., Hydra).  I've tested this for 0.20.4, although willing to retest the MKL-enabled variant if you'll update the submission.
