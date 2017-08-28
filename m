From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add behave
Date: Mon, 28 Aug 2017 07:15:09 +0000
Message-ID: <28628.rc135455573@nixpkgs.nixlore.dev>
In-Reply-To: <28628.patch.a11c72c574a7@nixpkgs.nixlore.dev>
References: <28628@nixpkgs.nixlore.dev> <28628.patch.a11c72c574a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28628#discussion_r135455573
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/behave/default.nix b/pkgs/development/python-modules/behave/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "mirror://pypi/b/${pname}/${name}.tar.gz";
> +    sha256 = "81b731ac5187e31e4aad2594944fa914943683a9818320846d037c5ebd6d5d0b";
> +  };
> +
> +  nativeBuildInputs = [ mock nose pyhamcrest strace ];
> +  propagatedBuildInputs = [ glibcLocales parse parse-type six ];

`glibcLocales` should not be propagated
