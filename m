From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbeams: init at 1.0.3
Date: Thu, 12 Mar 2020 11:11:53 +0000
Message-ID: <82007.rc391550469@nixpkgs.nixlore.dev>
In-Reply-To: <82007.rc389349097@nixpkgs.nixlore.dev>
References: <82007@nixpkgs.nixlore.dev> <82007.rc389349097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82007#discussion_r391550469
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cbeams/default.nix b/pkgs/misc/cbeams/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    inherit pname version;
> +    sha256 = "0y5q2d4kfrlihj00a4sfwjn9g6a0bwlmnv22xssyldyhlkj1p0aj";
> +  };
> +
> +  propagatedBuildInputs = [ blessings docopt ];
> +
> +  postPatch = ''
> +    sed -i "s/docopt==0.6.1/docopt/; s/blessings==1.6/blessings/" setup.py

@doronbehar: Thanks. Otherwise, we can wait until this is merged upstream. Afterwards I would update the PR.
