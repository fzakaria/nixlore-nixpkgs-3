From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.transformers: init at 2.2.1
Date: Sun, 08 Dec 2019 00:21:47 +0000
Message-ID: <75106.rc355151477@nixpkgs.nixlore.dev>
In-Reply-To: <75106.rc355100785@nixpkgs.nixlore.dev>
References: <75106@nixpkgs.nixlore.dev> <75106.rc355100785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75106#discussion_r355151477
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/transformers/default.nix b/pkgs/development/python-modules/transformers/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1p8p3lhhiyk1xl9gpgq4vbchyz57v3w7hhvsj1r90zs3cckindl8";
> +  };
> +
> +  # Tests disabled because requires downloading additional files from s3
> +  # as well as having tensorflow and/or pytorch installed to perform them.
> +  doCheck = false;

the -k arguments will just filter based on a substring of any test. I just ran the entire test suite, saw which failed, and determined whether it was an issue due to the sandbox environment or an issue with the package. In this case, that one test failure just because of the sandbox environment which is fine.
