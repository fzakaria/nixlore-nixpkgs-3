From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] init devpi-server at 4.3.1, bump devpi-client
Date: Tue, 05 Dec 2017 11:51:31 +0000
Message-ID: <32335.rc154922234@nixpkgs.nixlore.dev>
In-Reply-To: <32335.rc154916000@nixpkgs.nixlore.dev>
References: <32335@nixpkgs.nixlore.dev> <32335.rc154916000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32335#discussion_r154922234
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-timeout/default.nix b/pkgs/development/python-modules/pytest-timeout/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  version = "1.2.1";
> +  name = "${pname}-${version}";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1kdp6qbh5v1168l99rba5yfzvy05gmzkmkhldgp36p9xcdjd5dv8";
> +  };
> +  buildInputs = [ pytest ];

Correct. `pytest` plugins do not propagate `pytest` because it should be possible to use a different `pytest` with a certain plugin.
