From: "fkz" <fkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spurious syntax error in config.nix
Date: Tue, 23 Feb 2016 06:29:08 +0000
Message-ID: <13384.c187566818@nixpkgs.nixlore.dev>
In-Reply-To: <13384@nixpkgs.nixlore.dev>
References: <13384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13384#issuecomment-187566818
X-GitHub-Login: fkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

an empty file (or file only consisting of comments) is not a valid nix file, e. g.

```
$ echo "" > test.nix
$ nix-instantiate  --parse test.nix
error: syntax error, unexpected $end, at test.nix:1:1
```

A default config.nix would be just the empty set `{}`

Don't see a problem with your line `{pkgs}: {allowUnfree=true;}`
