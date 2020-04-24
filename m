From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.manticore: init at 0.3.5
Date: Fri, 24 Apr 2020 18:37:01 +0000
Message-ID: <85810.rc414783530@nixpkgs.nixlore.dev>
In-Reply-To: <85810.patch.ca9a626d5424@nixpkgs.nixlore.dev>
References: <85810@nixpkgs.nixlore.dev> <85810.patch.ca9a626d5424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85810#discussion_r414783530
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyevmasm/default.nix b/pkgs/development/python-modules/pyevmasm/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  version = "0.2.3";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1xpwffnjv65rjr3w7i6v29n2b6a9h5xmsjp1qpxc9ysvsbi38cqv";
> +  };
> +
> +  propagatedBuildInputs = [ future ];

Does this have built-in tests? ``setuptools test`` doesn't fail if tests are missing, AFAIK.
