From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scyther: init at 1.1.3
Date: Mon, 10 Jul 2017 08:55:50 +0000
Message-ID: <27006.rc126366445@nixpkgs.nixlore.dev>
In-Reply-To: <27006.patch.313b8b7e4bc2@nixpkgs.nixlore.dev>
References: <27006@nixpkgs.nixlore.dev> <27006.patch.313b8b7e4bc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27006#discussion_r126366445
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/programming/scyther/default.nix b/pkgs/applications/science/programming/scyther/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +  propagatedBuildInputs = [] ++ lib.optional includeGUI [
> +    python27Packages.wxPython
> +    graphviz
> +  ];
> +  
> +  dontUseCmakeBuildDir = true;
> +  cmakeFlags = [ "-DCMAKE_C_FLAGS=\"-std=gnu89\"" ];

`"-DCMAKE_C_FLAGS=-std=gnu89"` does the same.
