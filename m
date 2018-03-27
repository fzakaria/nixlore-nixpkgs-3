From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pysdl2: init at 0.9.6
Date: Tue, 27 Mar 2018 10:59:29 +0000
Message-ID: <36506.rc177384752@nixpkgs.nixlore.dev>
In-Reply-To: <36506.patch.ad399afd6f3a@nixpkgs.nixlore.dev>
References: <36506@nixpkgs.nixlore.dev> <36506.patch.ad399afd6f3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36506#discussion_r177384752
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysdl2/default.nix b/pkgs/development/python-modules/pysdl2/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  version = "0.9.6";
> +  # The tests use OpenGL using find_library, which would have to be
> +  # patched; also they seem to actually open X windows and test stuff
> +  # like "screensaver disabling", which would have to be cleverly
> +  # sandboxed. Disable for now.
> +  doCheck = false;
> +
> +  src = fetchurl {

fetchPypi
