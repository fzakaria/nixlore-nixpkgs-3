From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: get rid of composableDerivation
Date: Sat, 21 Jul 2018 16:10:02 +0000
Message-ID: <43900.c406806678@nixpkgs.nixlore.dev>
In-Reply-To: <43900@nixpkgs.nixlore.dev>
References: <43900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43900#issuecomment-406806678
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I've tried to build this and something seems to be very wrong compared to master.

It doesn't build the package.

Example:
```
~/code/nixpkgs $ nix-build -A php72
these paths will be fetched (14.33 MiB download, 14.35 MiB unpacked):
  /nix/store/p0v3nx2k48qaqhqwqkbbpdyji8n7v3rv-php-7.2.7.tar.bz2
copying path '/nix/store/p0v3nx2k48qaqhqwqkbbpdyji8n7v3rv-php-7.2.7.tar.bz2' from 'https://cache.nixos.org'...
/nix/store/p0v3nx2k48qaqhqwqkbbpdyji8n7v3rv-php-7.2.7.tar.bz2
```

It barely downloaded anything except from the sources. And then I tried to list the `results` symlink but failed at first because `results` is a symlink to `/nix/store/p0v3nx2k48qaqhqwqkbbpdyji8n7v3rv-php-7.2.7.tar.bz2`
