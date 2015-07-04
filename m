From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patsy: init at 0.3.0
Date: Sat, 04 Jul 2015 16:10:08 +0000
Message-ID: <8635.c118527232@nixpkgs.nixlore.dev>
In-Reply-To: <8635@nixpkgs.nixlore.dev>
References: <8635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8635#issuecomment-118527232
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to set-up an environment in which your package is properly available from the python interpreted. One way to do so is to use `nix-shell`. E.g.:

```
nix-shell -p python34Packages.patsy
```

More details may be found in the [wiki](https://nixos.org/wiki/Development_Environments).
