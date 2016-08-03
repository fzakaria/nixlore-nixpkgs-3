From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Invalid ELF header
Date: Wed, 03 Aug 2016 02:51:43 +0000
Message-ID: <17463.c237119868@nixpkgs.nixlore.dev>
In-Reply-To: <17463@nixpkgs.nixlore.dev>
References: <17463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17463#issuecomment-237119868
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sounds like an issue with 32-bit vs 64-bit incompatibility. Do you know whether you are on x86_64 or i686?

Also try running this:

```
nix-instantiate --eval -E 'builtins.currentSystem'
```
