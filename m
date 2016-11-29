From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keras: 1.0.3 -> 1.1.1
Date: Tue, 29 Nov 2016 21:54:18 +0000
Message-ID: <20798.rc90123084@nixpkgs.nixlore.dev>
In-Reply-To: <20798.r10647506@nixpkgs.nixlore.dev>
References: <20798@nixpkgs.nixlore.dev> <20798.r10647506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20798#discussion_r90123084
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/theano/cuda/default.nix b/pkgs/development/python-modules/theano/cuda/default.nix
> @@ -18,29 +18,29 @@
> [...]
> -    sed -i -re "s/(ctx.bin_id\[\-2\])/int(\1)/g" subtensor.py
> -
> -    sed -i -re '2s/^/from builtins import bytes\n/g' dnn.py
> -    sed -i -re "s/(b'30')/int(bytes(\1))/g" dnn.py
> -    sed -i -re "s/(ctx.bin_id\[\-2:\])/int(\1)/g" dnn.py
> -    popd
> -  '';
> +#  patchPhase = ''

Please remove this if it is no longer used.
