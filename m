From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add Paket2Nix-1.0.2.0
Date: Tue, 24 Nov 2015 14:06:58 +0000
Message-ID: <11158.c159277225@nixpkgs.nixlore.dev>
In-Reply-To: <11158@nixpkgs.nixlore.dev>
References: <11158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11158#issuecomment-159277225
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to suggest that you put the version information of the packages you add into an extra variable, so updates become more simple.

For example, you have:

``` nix
#...
name = "foo-1.2.3"
src = fetchurl { url = ".../foo/1.2.3..."; # ...
```

but better would be

``` nix
version = "1.2.3";
name = "foo-${version}"
src = fetchurl { url = ".../foo/${version}..."; # ...
```
