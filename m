From: "oneingan" <oneingan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] home-assistant: add sonos component dependencies
Date: Sat, 04 May 2019 15:26:47 +0000
Message-ID: <60853.rc280985278@nixpkgs.nixlore.dev>
In-Reply-To: <60853.rc280975992@nixpkgs.nixlore.dev>
References: <60853@nixpkgs.nixlore.dev> <60853.rc280975992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60853#discussion_r280985278
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysonos/default.nix b/pkgs/development/python-modules/pysonos/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    inherit pname version;
> +    sha256 = "1pfm23v2mj8l878ilpy9xb0jbkpncnwyf4432haraswvf1cg2bxh";
> +  };
> +
> +  propagatedBuildInputs = [ xmltodict requests ifaddr ];
> +
> +  # Need to override pytest-conv to an old version
> +  doCheck = false;

of course,
`` pytest-cov>=2.4.0,<2.6 ``
in ``requirements-dev.txt`` file. Ok, I will try with 2.6.1 then.
