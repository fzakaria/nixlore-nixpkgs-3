From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.asyncssh: 1.15.1 -> 1.16.1
Date: Wed, 24 Apr 2019 08:46:42 +0000
Message-ID: <60096.rc278016981@nixpkgs.nixlore.dev>
In-Reply-To: <60096.patch.a39bb0fd9953@nixpkgs.nixlore.dev>
References: <60096@nixpkgs.nixlore.dev> <60096.patch.a39bb0fd9953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60096#discussion_r278016981
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asyncssh/default.nix b/pkgs/development/python-modules/asyncssh/default.nix
> @@ -23,17 +40,20 @@ buildPythonPackage rec {
> [...]
> +    rm tests/sspi_stub.py
>    '';
>  
>    meta = with stdenv.lib; {
>      description = "Provides an asynchronous client and server implementation of the SSHv2 protocol on top of the Python asyncio framework";
> -    homepage    = https://pypi.python.org/pypi/asyncssh;
> -    license     = licenses.epl20;
> +    homepage = https://pypi.python.org/pypi/asyncssh;

```suggestion
    homepage = http://asyncssh.timeheart.net/;
```
