From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.thumbor: fix build
Date: Sun, 18 Mar 2018 07:29:53 +0000
Message-ID: <37147.rc175279976@nixpkgs.nixlore.dev>
In-Reply-To: <37147.patch.23e6689578d8@nixpkgs.nixlore.dev>
References: <37147@nixpkgs.nixlore.dev> <37147.patch.23e6689578d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37147#discussion_r175279976
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/thumbor/default.nix b/pkgs/development/python-modules/thumbor/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    libthumbor
> +    opencv
> +    webcolors
> +    piexif
> +    statsd
> +  ] ++ lib.optionals (!isPy3k) [ futures thumborPexif ];
> +
> +  doCheck = false;

Include a motivation here (I saw you gave it in the PR message)
