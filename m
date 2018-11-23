From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-google-auth: init at 0.0.29
Date: Fri, 23 Nov 2018 21:52:52 +0000
Message-ID: <50863.rc236021728@nixpkgs.nixlore.dev>
In-Reply-To: <50863@nixpkgs.nixlore.dev>
References: <50863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50863#discussion_r236021728
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aws-google-auth/default.nix b/pkgs/development/python-modules/aws-google-auth/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  checkInputs = [ mock ];
> +
> +  preCheck = ''
> +    export HOME=$TMPDIR
> +  '';
> +
> +  # PyPI tarball is missing some test files
> +  doCheck = false;

They you should probably use `fetchFromGitHub` to get the source from the github repo which has all of the tests.
