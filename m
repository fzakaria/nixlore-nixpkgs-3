From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.nltk: 3.2.5 -> 3.4
Date: Thu, 11 Apr 2019 11:09:07 +0000
Message-ID: <59204.rc274371305@nixpkgs.nixlore.dev>
In-Reply-To: <59204.rc274317989@nixpkgs.nixlore.dev>
References: <59204@nixpkgs.nixlore.dev> <59204.rc274317989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59204#discussion_r274371305
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nltk/default.nix b/pkgs/development/python-modules/nltk/default.nix
> @@ -1,17 +1,21 @@
> [...]
> -  propagatedBuildInputs = [ six ];
> +  propagatedBuildInputs = [ six ] ++ lib.optional (!isPy3k) singledispatch;
> 
> -  disabled = pythonOlder "2.7" || pythonOlder "3.4" && (pythonAtLeast "3.0");
> +  # TODO: remove patch during update to new version
> +  patchPhase = ''
> +  sed -ie 's/singledispatch/singledispatch; python_version < \\"3.4\\"/g' setup.py
> +  '';

It is way more robust than a sed. If the patch does not apply, the build fails. If your sed breaks something, we end up with a strange error output to debug - or worse a half-working package.
