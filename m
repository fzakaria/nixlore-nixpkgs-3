From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.bumpversion: init at 0.5.3
Date: Fri, 08 Feb 2019 17:13:49 +0000
Message-ID: <55034.rc255160597@nixpkgs.nixlore.dev>
In-Reply-To: <55034.patch.7676f6cccb9f@nixpkgs.nixlore.dev>
References: <55034@nixpkgs.nixlore.dev> <55034.patch.7676f6cccb9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55034#discussion_r255160597
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bumpversion/default.nix b/pkgs/development/python-modules/bumpversion/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "peritus";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "08zjxa9k15jrvjy7j7qbwjkggcisbx2x4yh5rva4slnjrk3qhmx8";
> +  };
> +
> +  # checkInputs = [ pytest mock git mercurial ];

No need to comment these out. They won't be used unless checks are enabled.
