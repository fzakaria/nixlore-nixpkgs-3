From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papi: init at 5.6.0
Date: Thu, 13 Sep 2018 18:04:41 +0000
Message-ID: <46619.rc217481153@nixpkgs.nixlore.dev>
In-Reply-To: <46619.patch.41eddb518550@nixpkgs.nixlore.dev>
References: <46619@nixpkgs.nixlore.dev> <46619.patch.41eddb518550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46619#discussion_r217481153
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/benchmark/papi/default.nix b/pkgs/development/libraries/science/benchmark/papi/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  doCheck = true;
> +  checkTarget = "test";
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://icl.utk.edu/papi/;
> +    description = "PAPI provides the tool designer and application engineer with a consistent interface and methodology for use of the performance counter hardware found in most major microprocessors";
> +    license = licenses.bsdOriginal;
> +    maintainers = [ maintainers.costrouc ];

Please add `meta.platforms`.
