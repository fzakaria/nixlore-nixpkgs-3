From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python-openid: init at 2.2.5
Date: Fri, 13 Apr 2018 07:30:36 +0000
Message-ID: <38788.rc181305889@nixpkgs.nixlore.dev>
In-Reply-To: <38788.patch.61fbe4689fdd@nixpkgs.nixlore.dev>
References: <38788@nixpkgs.nixlore.dev> <38788.patch.61fbe4689fdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38788#discussion_r181305889
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-openid/default.nix b/pkgs/development/python-modules/python-openid/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    inherit pname version;
> +    sha256 = "1vvhxlghjan01snfdc4k7ykd80vkyjgizwgg9bncnin8rqz1ricj";
> +  };
> +
> +  propagatedBuildInputs = [
> +    django
> +    twill
> +    pycrypto

Are these really runtime dependencies? I don't see any `install_requires` in https://github.com/openid/python-openid/blob/2.2.5/setup.py.
