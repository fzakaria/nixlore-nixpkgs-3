From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] A Collection of new python packages
Date: Sat, 02 Sep 2017 08:53:23 +0000
Message-ID: <28861.rc136692174@nixpkgs.nixlore.dev>
In-Reply-To: <28861.patch.55aba34326a4@nixpkgs.nixlore.dev>
References: <28861@nixpkgs.nixlore.dev> <28861.patch.55aba34326a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28861#discussion_r136692174
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asana/default.nix b/pkgs/development/python-modules/asana/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    inherit pname version;
> +    sha256 = "0skai72392n3i1c4bl3hn2kh5lj990qsbasdwkbjdcy6vq57jggf";
> +  };
> +
> +  buildInputs = [ pytest ];
> +  propagatedBuildInputs = [ requests requests_oauthlib six ];
> +
> +  patchPhase = ''

`postPatch` is preferable so that one can still use `patches` in the `patchPhase`.
