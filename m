From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Mark broken master
Date: Fri, 17 Apr 2020 10:07:17 +0000
Message-ID: <85417.rc410125598@nixpkgs.nixlore.dev>
In-Reply-To: <85417.patch.b342ca9c8e13@nixpkgs.nixlore.dev>
References: <85417@nixpkgs.nixlore.dev> <85417.patch.b342ca9c8e13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85417#discussion_r410125598
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-jsonrpc-server/default.nix b/pkgs/development/python-modules/python-jsonrpc-server/default.nix
> @@ -34,5 +34,6 @@ buildPythonPackage rec {
>      description = "A Python 2 and 3 asynchronous JSON RPC server";
>      license = licenses.mit;
>      maintainers = [ maintainers.mic92 ];
> +    broken = true;

This one is not broken afaik. It is needed for the python-language-server,
which is important.

```
Build Status for nixpkgs.python36Packages.python-jsonrpc-server.x86_64-linux on unstable
✔ python3.6-python-jsonrpc-server-0.0.2 from 2018-10-24 - https://hydra.nixos.org/build/83221618
```

Tested for all python versions!
