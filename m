From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] rust uplift for 17.03
Date: Fri, 30 Jun 2017 11:52:10 +0000
Message-ID: <26970.c312247788@nixpkgs.nixlore.dev>
In-Reply-To: <26970@nixpkgs.nixlore.dev>
References: <26970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26970#issuecomment-312247788
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure it's possible to achieve the succinct dependency declaration, it requires a Cargo.toml + Cargo.lock + Cargo.lock.nix. 

In an attempt to rescue the succinct dependency declaration the `default.nix` could call the `Cargo.lock.nix` file, this way users are only exposed to this:

``` nix
{ agent, edges, mods, pkgs }:

agent {
  src = ./.;
  edges = with edges; [ PrimBool ];
  mods = with mods.rs; [ ./Cargo.lock.nix ];
  osdeps = with pkgs; [];
}
```

Though the urgency of a functional dependency calculator is more important than aesthetics atm/imho.
