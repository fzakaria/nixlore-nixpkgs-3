From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install -I is broken
Date: Mon, 02 Oct 2017 13:23:19 +0000
Message-ID: <29986.c333532806@nixpkgs.nixlore.dev>
In-Reply-To: <29986@nixpkgs.nixlore.dev>
References: <29986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29986#issuecomment-333532806
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From `nixos-install(1)` man page:

```
       -I
           Add a path to the Nix expression search path. This option may be given multiple times. See the NIX_PATH
           environment variable for information on the semantics of the Nix search path. Paths added through -I take
           precedence over NIX_PATH.
```

@danbst, why is it worse than you thought? It seems to do what it should do: add `-I` and its argument to build flags to be used in `nix-build` further down the road.
