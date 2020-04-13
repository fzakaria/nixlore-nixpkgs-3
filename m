From: "jonafato" <jonafato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ofxtools: unbreak
Date: Mon, 13 Apr 2020 02:41:06 +0000
Message-ID: <85018.rc407291629@nixpkgs.nixlore.dev>
In-Reply-To: <85018.rc407271096@nixpkgs.nixlore.dev>
References: <85018@nixpkgs.nixlore.dev> <85018.rc407271096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85018#discussion_r407291629
X-GitHub-Login: jonafato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ofxtools/default.nix b/pkgs/development/python-modules/ofxtools/default.nix
> @@ -1,30 +1,40 @@
> [...]
> +    HOME=$TMPDIR
> +  '';
> +  checkInputs = [ nose ];
>    checkPhase = ''
> -    ${python.interpreter} -m unittest discover -s ofxtools
> +    runHook preCheck
> +    nosetests tests/*.py
> +    runHook postCheck

Thanks, updated.
