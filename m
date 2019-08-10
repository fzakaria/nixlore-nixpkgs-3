From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Packages for the python coreapi client
Date: Sat, 10 Aug 2019 11:46:57 +0000
Message-ID: <66391.rc312700290@nixpkgs.nixlore.dev>
In-Reply-To: <66391.patch.cecfde44e6f6@nixpkgs.nixlore.dev>
References: <66391@nixpkgs.nixlore.dev> <66391.patch.cecfde44e6f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66391#discussion_r312700290
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/coreschema/default.nix b/pkgs/development/python-modules/coreschema/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "01qn9bfkklpjkr0zn6bd5fr372n1jd5p455scw4ap0nl0xh500wm";
> +  };
> +
> +  patchPhase = ''
> +    rm -f coreschema/encodings/corejson.py

Could these at least come with a comment explaining them? Otherwise they're a bit scary to see. Also, if they are only for python 3 it's probably better to only do this conditionally.
