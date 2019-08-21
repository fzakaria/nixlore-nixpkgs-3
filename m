From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using postgis & postgresql inside a nix-shell
Date: Wed, 21 Aug 2019 17:45:45 +0000
Message-ID: <38369.c523573319@nixpkgs.nixlore.dev>
In-Reply-To: <38369@nixpkgs.nixlore.dev>
References: <38369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38369#issuecomment-523573319
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as for `psycopg2`, pg has to overriden there. Unfortunately, there isn't an easy way.
```
self: super: {
   python = super.python.override {
    self = self.python;
    packageOverrides = pself: psuper: {
      psycopg2 = psuper.psycopg2.override { postgresql = self.postgresql_11; };
    };
   };
}
```
Something like that. But I agree, `libpg` should be extracted to separate package.
