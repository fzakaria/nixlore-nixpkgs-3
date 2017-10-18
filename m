From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pysc2: init at 1.2
Date: Wed, 18 Oct 2017 21:21:19 +0000
Message-ID: <30552.rc145546819@nixpkgs.nixlore.dev>
In-Reply-To: <30552.patch.08508f531932@nixpkgs.nixlore.dev>
References: <30552@nixpkgs.nixlore.dev> <30552.patch.08508f531932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30552#discussion_r145546819
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/absl-py/default.nix b/pkgs/development/python-modules/absl-py/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  version = "0.1.3";
> +  name = "absl-py-${version}";
> +
> +  src = fetchurl {
> +    url = "mirror://pypi/a/absl-py/${name}.tar.gz";

Please use here in and in the other cases `fetchPypi` instead of `fetchurl`.
