From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mkDerivation: cleaner handling of the `name` argument
Date: Mon, 04 Feb 2019 14:18:28 +0000
Message-ID: <55053.c460265109@nixpkgs.nixlore.dev>
In-Reply-To: <55053@nixpkgs.nixlore.dev>
References: <55053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55053#issuecomment-460265109
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl I pushed one commit on top of this that hopefully is okay with you. It doesn't set name to pname-version unless name is actually given. This means that something like this:

```
(import ./. {}).stdenv.mkDerivation {}
```

produces

```
error: derivation name missing
```

Which IMO is better than the old behavior where you would get something like:

```
error: attribute 'pname' missing, at /home/mbauer/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:181:21
```

or even older:

```
error: illegal name: '.drv'
```
