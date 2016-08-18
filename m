From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1: add mechanism which lustrates all impurities from /
Date: Thu, 18 Aug 2016 15:46:20 +0000
Message-ID: <17784.c240766089@nixpkgs.nixlore.dev>
In-Reply-To: <17784@nixpkgs.nixlore.dev>
References: <17784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17784#issuecomment-240766089
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ibrahimsag, were you using user data to deploy or loging in by hand?

I needed a few modifications before I was able to use user data to convert the box to NixOS without logging in with:

```
#cloud-config

runcmd:
  - curl https://raw.githubusercontent.com/obadz/nixos-infect/nixos-infect-with-lustrate/nixos-infect | bash 2>&1 | tee /tmp/infect.log
```
