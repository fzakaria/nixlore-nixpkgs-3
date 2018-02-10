From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pynacl: 0.3.0 -> 1.2.1
Date: Sat, 10 Feb 2018 23:57:13 +0000
Message-ID: <34826.rc167414850@nixpkgs.nixlore.dev>
In-Reply-To: <34826.patch.97982f264af9@nixpkgs.nixlore.dev>
References: <34826@nixpkgs.nixlore.dev> <34826.patch.97982f264af9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34826#discussion_r167414850
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynacl/default.nix b/pkgs/development/python-modules/pynacl/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  propagatedBuildInputs = [ libsodium cffi six ];
> +
> +  checkPhase = ''
> +    coverage run --source nacl --branch -m pytest
> +  '';
> +  
> +  meta = with stdenv.lib; {
> +    aintainers = with maintainers; [ va1entin ];

`maintainers`
