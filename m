From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbeams: init at 1.0.3
Date: Sun, 08 Mar 2020 08:53:41 +0000
Message-ID: <82007.rc389349097@nixpkgs.nixlore.dev>
In-Reply-To: <82007.patch.2e9cfaf3cf16@nixpkgs.nixlore.dev>
References: <82007@nixpkgs.nixlore.dev> <82007.patch.2e9cfaf3cf16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82007#discussion_r389349097
X-GitHub-Login: doronbehar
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

Are you sure that unpinning this dependencies doesn't break the package? I'm sure there was a reason for upstream to pin them in the first place. If you think there shouldn't be a reason to do so, please contact upstream and perhaps add a comment explaining this.
