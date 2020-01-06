From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.skorch: init at 0.8.0
Date: Mon, 06 Jan 2020 02:42:44 +0000
Message-ID: <76997.rc363141257@nixpkgs.nixlore.dev>
In-Reply-To: <76997.rc363140703@nixpkgs.nixlore.dev>
References: <76997@nixpkgs.nixlore.dev> <76997.rc363140703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76997#discussion_r363141257
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skorch/default.nix b/pkgs/development/python-modules/skorch/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    runHook preCheck
> +    pytest -k 'not test_load_cuda_params_to_cpu and not test_pickle_load'
> +    runHook postCheck
> +  '';
> +  # on CPU, these expect artifacts from previous GPU run
> +
> +  meta = with stdenv.lib; {
> +    inherit (src.meta) homepage;

Fixed.
