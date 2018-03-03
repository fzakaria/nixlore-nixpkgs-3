From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RDY] init gpg python bindings + Alot: 0.5.1 -> 0.7.0
Date: Sat, 03 Mar 2018 07:16:37 +0000
Message-ID: <30429.c370126211@nixpkgs.nixlore.dev>
In-Reply-To: <30429@nixpkgs.nixlore.dev>
References: <30429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30429#issuecomment-370126211
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I succeeded in building a wheel but first I had to generate an egg (I thought wheels were supposed to replace eggs ? )  but the wheel looks empty, it just contains metadata. so the install process is smooth but once running `import gpg`, nothing happens since there are no gpg headers
```
/nix/store/l8fv56j5162iymyv9514vnnjr10kfvyg-python2.7-gpg-1.10.0/lib/python2.7/site-packages:
gpg-1.10.1.dist-info

/nix/store/l8fv56j5162iymyv9514vnnjr10kfvyg-python2.7-gpg-1.10.0/lib/python2.7/site-packages/gpg-1.10.1.dist-info:
DESCRIPTION.rst  INSTALLER  METADATA  metadata.json  RECORD  top_level.txt  WHEEL
```
I've tried other Makefile targets install-exec-local without success.
