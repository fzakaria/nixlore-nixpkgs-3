From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pynacl: 0.3.0 -> 1.2.1
Date: Sun, 11 Feb 2018 00:20:34 +0000
Message-ID: <34826.rc167415211@nixpkgs.nixlore.dev>
In-Reply-To: <34826.rc167415157@nixpkgs.nixlore.dev>
References: <34826@nixpkgs.nixlore.dev> <34826.rc167415157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34826#discussion_r167415211
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynacl/default.nix b/pkgs/development/python-modules/pynacl/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  '';
> +  
> +  meta = with stdenv.lib; {
> +    maintainers = with maintainers; [ va1entin ];
> +    description = "Python binding to the Networking and Cryptography (NaCl) library";
> +    homepage = https://github.com/pyca/pynacl/;
> +    license = licenses.asl20;
> +    platforms = platforms.linux;

Actually, most python packages shouldn't specify `platforms` at all. It is set automatically.
