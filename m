From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pysensors: init at 2017-07-13
Date: Sun, 15 Apr 2018 10:54:44 +0000
Message-ID: <38957.rc181578368@nixpkgs.nixlore.dev>
In-Reply-To: <38957.patch.6392fb3d6ca5@nixpkgs.nixlore.dev>
References: <38957@nixpkgs.nixlore.dev> <38957.patch.6392fb3d6ca5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38957#discussion_r181578368
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysensors/default.nix b/pkgs/development/python-modules/pysensors/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "bastienleonard";
> +    repo = "pysensors";
> +    rev = "ef46fc8eb181ecb8ad09b3d80bc002d23d9e26b3";
> +    sha256 = "1xvbxnkz55fk5fpr514263c7s7s9r8hgrw4ybfaj5a0mligmmrfm";
> +  };
> +
> +  propagatedBuildInputs = [ lm_sensors ];

Since this isn't a python library, it belongs into `buildInputs`.
