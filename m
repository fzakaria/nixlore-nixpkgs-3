From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Move ansible to python-modules and use toPythonApplication + ansible related packages
Date: Sun, 24 Feb 2019 23:05:08 +0000
Message-ID: <56323.rc259646459@nixpkgs.nixlore.dev>
In-Reply-To: <56323.rc259645243@nixpkgs.nixlore.dev>
References: <56323@nixpkgs.nixlore.dev> <56323.rc259645243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56323#discussion_r259646459
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ansible-kernel/default.nix b/pkgs/development/python-modules/ansible-kernel/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    inherit pname version;
> +    sha256 = "a59039a1724c0f4f4435316e2ad3383f2328ae61f190e74414a66cc8c4637636";
> +  };
> +
> +  propagatedBuildInputs = [ ipywidgets six docopt tqdm jupyter psutil pyyaml ansible-runner ansible ];
> +
> +  postPatch = ''
> +   touch LICENSE.md

added note to update when your Pr is mereged. Fixed.
