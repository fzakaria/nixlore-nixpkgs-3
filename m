From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.alarmdecoder: init at v1.13.9
Date: Sat, 28 Mar 2020 11:00:19 +0000
Message-ID: <83583.rc399649075@nixpkgs.nixlore.dev>
In-Reply-To: <83583.patch.b5855b984734@nixpkgs.nixlore.dev>
References: <83583@nixpkgs.nixlore.dev> <83583.patch.b5855b984734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83583#discussion_r399649075
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyftdi/default.nix b/pkgs/development/python-modules/pyftdi/default.nix
> @@ -1,26 +1,31 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "063kwvgw7g4nn09pyqwqy72vnhzw0aajg23bi32vr0k49g8fx27s";
>    };
>  
>    propagatedBuildInputs = [ pyusb pyserial ];
>  
> +  doCheck = true;

unfortunately, this says it executes zero tests every time, not sure what's wrong.
