From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Merge pure-darwin stdenv
Date: Thu, 18 Jun 2015 17:34:26 +0000
Message-ID: <8363.c113229736@nixpkgs.nixlore.dev>
In-Reply-To: <8363@nixpkgs.nixlore.dev>
References: <8363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8363#issuecomment-113229736
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On NixOS I'm getting

```
error: derivation 'foobar.drv' requested impure path ‘/dev/zero’, but it was not in allowed-impure-host-deps (‘/bin/usr/bin’)
```

so now I'm testing it with that list conditionally enabled on Darwin only.

EDIT: it's probable that just some simple `nix.conf` tweaks are needed, but I prefer to be conservative for now.
