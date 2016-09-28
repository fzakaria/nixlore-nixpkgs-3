From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: easier detection of mass rebuilds
Date: Wed, 28 Sep 2016 21:33:48 +0000
Message-ID: <19045.c250307530@nixpkgs.nixlore.dev>
In-Reply-To: <19045@nixpkgs.nixlore.dev>
References: <19045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19045#issuecomment-250307530
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it looks like creating a diff with `--out-path` could be used to do part of this, but there are a bunch of issues with that approach.

```
nix-env -f https://github.com/NixOS/nixpkgs/archive/master.tar.gz -qaP --out-path --argstr system x86_64-linux
```
