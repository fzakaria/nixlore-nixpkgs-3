From: "cessationoftime" <cessationoftime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cache.nixos.org sometimes unreachable
Date: Sat, 22 Oct 2016 18:57:09 +0000
Message-ID: <14874.c255546999@nixpkgs.nixlore.dev>
In-Reply-To: <14874@nixpkgs.nixlore.dev>
References: <14874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14874#issuecomment-255546999
X-GitHub-Login: cessationoftime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was unable to use the command: `nixos-rebuild build -I nixpkgs=/home/cvanvranken/nixpkgs`

until I added to nix.extraOptions in my /etc/nixos/configuration.nix

```
nix.extraOptions = ''
 binary-caches-parallel-connections = 3
 connect-timeout = 5
'';
```

This also prevented me from doing a fresh installation of nixos 16.09.  Had to copy my vm from an existing installation and edit.
