From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ethminer: init at 0.18.0-rc.0
Date: Sat, 16 Feb 2019 21:03:19 +0000
Message-ID: <55422.rc257477034@nixpkgs.nixlore.dev>
In-Reply-To: <55422.patch.3bfff36bdc05@nixpkgs.nixlore.dev>
References: <55422@nixpkgs.nixlore.dev> <55422.patch.3bfff36bdc05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55422#discussion_r257477034
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ethminer/default.nix b/pkgs/tools/misc/ethminer/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +                 "-Djsoncpp_DIR=${jsoncpp}/lib/cmake/jsoncpp"
> +                 "-Dethash_DIR=${ethash}/lib"
> +                 "-DCLI11_DIR=${cli11}"
> +  ];
> +
> +  configurePhase = ''
> +    mkdir -p build/install
> +    pushd build

use preConfigure for this, and then leave the  default configurePhase
