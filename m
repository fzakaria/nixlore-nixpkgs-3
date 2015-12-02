From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.psycopg2 build fails on Darwin
Date: Wed, 02 Dec 2015 12:53:55 +0000
Message-ID: <11394.c161283420@nixpkgs.nixlore.dev>
In-Reply-To: <11394@nixpkgs.nixlore.dev>
References: <11394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11394#issuecomment-161283420
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding the following to the `psycopg2` expression seems to fix it on Darwin, but I'm still not sure why it works on Linux or whether it's revealing some other weirdness about our Darwin environment.

``` nix
{
  # ...
  buildInputs = optional pkgs.stdenv.isDarwin pkgs.openssl;
  # ...
}
```
