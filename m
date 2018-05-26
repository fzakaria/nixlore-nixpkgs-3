From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: oracle-instantclient does not export required env variables
Date: Sat, 26 May 2018 00:10:56 +0000
Message-ID: <20354.c392218338@nixpkgs.nixlore.dev>
In-Reply-To: <20354@nixpkgs.nixlore.dev>
References: <20354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20354#issuecomment-392218338
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem here is that the `odpi` library that takes care of loading `libclntsh.so` needs to know where to load it from.
As there's no build-time discovery and dynamic linking of this library, but `dlopen()` is being used, you need to set `${LD_LIBRARY_PATH}` or `${ORACLE_HOME}/lib` at runtime.

In the `oracle-instantclient` expression, [we patch `odpi` to load libclntsh from the correct path](https://github.com/NixOS/nixpkgs/pull/40695/commits/311c44c03b78e9e126c957d56a7db14894f78a72).

The nodejs package installed by `npm` builds its own `odpi`, so it doesn't profit from this patch. I don't know how you could patch this while building through plain npm. Building all node packages through nix and patching while doing so might work too, although node packages are somewhat WIP. 

So for now on I'd suggest to set one of the environment variables, there's not much that can be done…
