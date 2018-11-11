From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyditz: init at 0.10.3
Date: Sun, 11 Nov 2018 12:40:36 +0000
Message-ID: <49637.rc232486396@nixpkgs.nixlore.dev>
In-Reply-To: <49637.patch.6be384a7c5f6@nixpkgs.nixlore.dev>
References: <49637@nixpkgs.nixlore.dev> <49637.patch.6be384a7c5f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49637#discussion_r232486396
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pyditz/default.nix b/pkgs/applications/misc/pyditz/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  version = "0.10.2";
> +
> +  src = pythonPackages.fetchPypi {
> +    inherit version;
> +    pname = "pyditz";
> +    sha256 = "0j405w0i0d98lzkblnyjqzd21dm73g80fws6smap002skfb85msk";
> +  };
> +  propagatedBuildInputs = [ python27 pythonPackages.pyyaml pythonPackages.six pythonPackages.jinja2 pythonPackages.cerberus11 ];

Can be simplified with ```propagatedBuildInputs = with pythonPackages; [ pyyaml ... ]```.
