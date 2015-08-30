From: "dfoxfranke" <dfoxfranke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-generic-builder: stop pre-pending "haskell-" to package names
Date: Sun, 30 Aug 2015 18:39:11 +0000
Message-ID: <9538.c136174188@nixpkgs.nixlore.dev>
In-Reply-To: <9538@nixpkgs.nixlore.dev>
References: <9538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9538#issuecomment-136174188
X-GitHub-Login: dfoxfranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the second invocation will want to _replace_ `curl` with `haskellPackages.curl`, the same way it does when I do this:

```
[dfranke@pathfinder:~]$ nix-env -iA nixos.curl3
installing ‘curl-7.15.0’

[dfranke@pathfinder:~]$ nix-env -iA nixos.curl
replacing old ‘curl-7.15.0’
installing ‘curl-7.43.0’
```
