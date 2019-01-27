From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Sun, 27 Jan 2019 14:39:50 +0000
Message-ID: <44086.rc251239743@nixpkgs.nixlore.dev>
In-Reply-To: <44086.rc251030584@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev> <44086.rc251030584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r251239743
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/filemagic/default.nix b/pkgs/development/python-modules/filemagic/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace magic/api.py --replace "ctypes.util.find_library('magic')" \
> +      "'${file}/lib/libmagic${stdenv.hostPlatform.extensions.sharedLibrary}'"
> +  '';
> +
> +  checkInputs = [ mock ];

Fixed: https://github.com/NixOS/nixpkgs/commit/78af4fb103a1e3748ef86d6f8c174ec11cb64f9f
