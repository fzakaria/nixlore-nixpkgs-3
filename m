From: "fishi0x01" <fishi0x01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] creddump: init at 0.3
Date: Sun, 08 Mar 2020 22:22:46 +0000
Message-ID: <78483.rc389411238@nixpkgs.nixlore.dev>
In-Reply-To: <78483.rc389410735@nixpkgs.nixlore.dev>
References: <78483@nixpkgs.nixlore.dev> <78483.rc389410735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78483#discussion_r389411238
X-GitHub-Login: fishi0x01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/creddump/default.nix b/pkgs/tools/security/creddump/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  };
> +
> +  # No setup.py is available
> +  dontBuild = true;
> +  doCheck = false;
> +  # run-time dependency 'Crypto.Hash'
> +  pythonPath = with python2Packages; [ pycrypto ];
> +  buildInput = [ python2 ];

Nice hint! Thank you.
