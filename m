From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] truffleHog: init at 2.0.91
Date: Sat, 12 May 2018 04:23:25 +0000
Message-ID: <40391.rc187763876@nixpkgs.nixlore.dev>
In-Reply-To: <40391@nixpkgs.nixlore.dev>
References: <40391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40391#discussion_r187763876
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/truffleHog/default.nix b/pkgs/tools/security/truffleHog/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    postPatch = ''
> +      sed -i "s/GitPython == 2.1.1/GitPython >= 2.1.1/" setup.py
> +    '';
> +
> +    buildInputs = [ ];
> +    propagatedBuildInputs = [ GitPython truffleHogRegexes ];
> +
> +    doCheck = false;

Add a comment why tests are disabled.
