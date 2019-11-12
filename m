From: "ingenieroariel" <ingenieroariel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.apache-airflow init 1.10.5
Date: Tue, 12 Nov 2019 19:57:33 +0000
Message-ID: <73074.rc345414333@nixpkgs.nixlore.dev>
In-Reply-To: <73074.rc344411958@nixpkgs.nixlore.dev>
References: <73074@nixpkgs.nixlore.dev> <73074.rc344411958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73074#discussion_r345414333
X-GitHub-Login: ingenieroariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/json-merge-patch/default.nix b/pkgs/development/python-modules/json-merge-patch/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "09898b6d427c08754e2a97c709cf2dfd7e28bd10c5683a538914975eab778d39";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace json_merge_patch/tests.py \
> +      --replace "import lib as merge" "import json_merge_patch.lib as merge"

Left a patch there and pulled it back via fetchpatch: https://github.com/OpenDataServices/json-merge-patch/pull/1
