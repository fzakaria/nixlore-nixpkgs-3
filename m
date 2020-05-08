From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tartube: 2.0.016 -> 2.1.0
Date: Fri, 08 May 2020 16:37:22 +0000
Message-ID: <87269.rc422244797@nixpkgs.nixlore.dev>
In-Reply-To: <87269.patch.d7c9582ba8f7@nixpkgs.nixlore.dev>
References: <87269@nixpkgs.nixlore.dev> <87269.patch.d7c9582ba8f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87269#discussion_r422244797
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playsound/default.nix b/pkgs/development/python-modules/playsound/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "TaylorSMarks";
> +    repo = "playsound";
> +    rev = "907f1fe73375a2156f7e0900c4b42c0a60fa1d00";
> +    sha256 = "1fh3m115h0c57lj2pfhhqhmsh5awzblb7csi1xc5a6f6slhl059k";
> +  };
> +
> +  doCheck = false;

Unit tests give a good indication that they package has a high degree of validity and correctness given the python package set.

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors.
