From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ethminer: init at 0.18.0-rc.0
Date: Sun, 17 Feb 2019 17:15:14 +0000
Message-ID: <55422.rc257514112@nixpkgs.nixlore.dev>
In-Reply-To: <55422.patch.3bfff36bdc05@nixpkgs.nixlore.dev>
References: <55422@nixpkgs.nixlore.dev> <55422.patch.3bfff36bdc05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55422#discussion_r257514112
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ethminer/default.nix b/pkgs/tools/misc/ethminer/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    "-Djsoncpp_DIR=${jsoncpp}/lib/cmake/jsoncpp"
> +    "-Dethash_DIR=${ethash}/lib"
> +    "-DCLI11_DIR=${cli11}"
> +  ];
> +
> +  nativeBuildInputs = [
> +    cmake
> +    cli11

I doubt cli11 is a nativeBuildInput. Since you pass the path to cli11 direcly in cmakeFlags, I think you don't need cli11
in nativeBuildInputs nor buildInputs
