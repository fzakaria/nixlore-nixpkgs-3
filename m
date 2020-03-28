From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.alarmdecoder: init at v1.13.9
Date: Sat, 28 Mar 2020 23:38:55 +0000
Message-ID: <83583.rc399722859@nixpkgs.nixlore.dev>
In-Reply-To: <83583.rc399649075@nixpkgs.nixlore.dev>
References: <83583@nixpkgs.nixlore.dev> <83583.rc399649075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83583#discussion_r399722859
X-GitHub-Login: jonringer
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

from their testing docs:
```
Most unit tests are disabled, as they require specific slaves, with a dedicated HW wiring. Reproducing such test environments can be challenging, as it requires dedicated test benchs.
```
I think just importing is fine
