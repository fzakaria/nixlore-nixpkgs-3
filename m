From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] managesieve: init at 0.6
Date: Sun, 13 Oct 2019 05:06:14 +0000
Message-ID: <71028.rc334262954@nixpkgs.nixlore.dev>
In-Reply-To: <71028.patch.77ad50de262f@nixpkgs.nixlore.dev>
References: <71028@nixpkgs.nixlore.dev> <71028.patch.77ad50de262f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71028#discussion_r334262954
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/managesieve/default.nix b/pkgs/development/python-modules/managesieve/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    inherit pname version;
> +    sha256 = "ee70e298e9b68eb81f93d52a1320a034fdc182f3927fdd551836fc93b0ed2c5f";
> +  };
> +
> +  doCheck = true;
> +
> +  checkInputs = [ pytestrunner pytest ];
> +  propagatedBuildInputs = [ ];

you can remove this as well as the doCheck which defaults to true;
