From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] Python: several fixes
Date: Sat, 10 Feb 2018 14:04:34 +0000
Message-ID: <28884.rc167399835@nixpkgs.nixlore.dev>
In-Reply-To: <28884.rc167399681@nixpkgs.nixlore.dev>
References: <28884@nixpkgs.nixlore.dev> <28884.rc167399681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28884#discussion_r167399835
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/testtools/default.nix b/pkgs/development/python-modules/testtools/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +#   disabled = isPy3k;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "15yxz8d70iy1b1x6gd7spvblq0mjxjardl4vnaqasxafzc069zca";
> +  };
> +
> +  propagatedBuildInputs = [ pbr python_mimeparse extras lxml unittest2 ];

I'll try enabling the tests as well
