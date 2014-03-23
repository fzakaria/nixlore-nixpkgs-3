From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support: Add writeTextDir (forgotten commit for merged nixos modules)
Date: Sun, 23 Mar 2014 15:09:29 +0000
Message-ID: <2006.c38385047@nixpkgs.nixlore.dev>
In-Reply-To: <2006@nixpkgs.nixlore.dev>
References: <2006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2006#issuecomment-38385047
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about making `writeTextDir` more useful then and actually avoid using `buildEnv` at all? Something like:

``` nix
writeTextDir [
  (nameValuePair "foo" "awesome content")
  (nameValuePair "bar" "even more awesome content")
]
```
