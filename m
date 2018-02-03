From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python CAN support
Date: Sat, 03 Feb 2018 07:49:28 +0000
Message-ID: <34473.rc165808180@nixpkgs.nixlore.dev>
In-Reply-To: <34473.patch.6c52f36468d2@nixpkgs.nixlore.dev>
References: <34473@nixpkgs.nixlore.dev> <34473.patch.6c52f36468d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34473#discussion_r165808180
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/canmatrix/default.nix b/pkgs/development/python-modules/canmatrix/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha256 = "1lb0krhchja2jqfsh5lsfgmqcchs1pd38akvc407jfmll96f4yqz";
> +  };
> +
> +  checkPhase = ''
> +    cd test
> +    python ./test.py

`${python.interpreter`. This is needed e.g. for `pypy`
