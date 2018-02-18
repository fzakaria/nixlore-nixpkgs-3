From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.requests-unixsocket: init at 0.1.5
Date: Sun, 18 Feb 2018 18:34:31 +0000
Message-ID: <35056.rc168960891@nixpkgs.nixlore.dev>
In-Reply-To: <35056.rc168948690@nixpkgs.nixlore.dev>
References: <35056@nixpkgs.nixlore.dev> <35056.rc168948690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35056#discussion_r168960891
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requests-unixsocket/default.nix b/pkgs/development/python-modules/requests-unixsocket/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0k19knydh0fzd7w12lfy18arl1ndwa0zln33vsb37yv1iw9w06x9";
> +  };
> +
> +  propagatedBuildInputs = [ requests ];
> +
> +  # has unpackaged test dependency pytest-capturelog, should be

I think it would be unnecessary, since not only is that functionality now upstream, there's a more popular fork "pytest-catchlog" which is packaged. Also, there are other unpackaged test deps besides that one.
