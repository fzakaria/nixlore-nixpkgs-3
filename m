From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.pkgs.graphviz: hardcode path to graphviz's bin/
Date: Thu, 20 Dec 2018 15:56:31 +0000
Message-ID: <52523.rc243323277@nixpkgs.nixlore.dev>
In-Reply-To: <52523.rc242944649@nixpkgs.nixlore.dev>
References: <52523@nixpkgs.nixlore.dev> <52523.rc242944649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52523#discussion_r243323277
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydot/default.nix b/pkgs/development/python-modules/pydot/default.nix
> @@ -1,23 +1,38 @@
> [...]
>      inherit pname version;
> -    sha256 = "02yp2k7p1kh0azwd932jhvfc3nxxdv9dimh7hdgwdnmp05yms6cq";
> +    sha256 = "d49c9d4dd1913beec2a997f831543c8cbd53e535b1a739e921642fe416235f01";
>    };
> +
> +  postPatch = ''
> +    substituteInPlace pydot.py \
> +      --replace "program_with_args = [program" "program_with_args = ['${graphviz}/bin/' + program" \

From this line it's hard to see what's happening or how it should look like. Considering we don't support Windows, I don't think it matters much.
