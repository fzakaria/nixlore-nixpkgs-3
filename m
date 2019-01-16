From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.jq: init at 0.1.6
Date: Wed, 16 Jan 2019 20:12:41 +0000
Message-ID: <54014.rc248434102@nixpkgs.nixlore.dev>
In-Reply-To: <54014.rc248171874@nixpkgs.nixlore.dev>
References: <54014@nixpkgs.nixlore.dev> <54014.rc248171874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54014#discussion_r248434102
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jq/default.nix b/pkgs/development/python-modules/jq/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  nativeBuildInputs = [cython];
> +
> +  preBuild = ''
> +    cython jq.pyx
> +  '';
> +
> +  propagatedBuildInputs = [jq];

You're right, it does.  I'll change this to `buildInputs`; I suspect the only difference will be in the contents of `$out/nix-support/propagated-build-inputs`
