From: "timsears" <timsears@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Customizing myEnvFun environment
Date: Mon, 19 Jan 2015 22:08:03 +0000
Message-ID: <5153.c70570034@nixpkgs.nixlore.dev>
In-Reply-To: <5153@nixpkgs.nixlore.dev>
References: <5153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5153#issuecomment-70570034
X-GitHub-Login: timsears
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into the same issue with a custom env package named `env-ghc784` (attribute name `ghcEnv_784`).

I find that
```
$ load-env-ghc784 
```
wipes out my aliases (including the one for 'which', which is actually an alias to bash builtin 'type -P'). Make me wonder what else got wiped out from my environment.

How does nix-shell differ?  In contrast to the above,
```
$ nix-shell "<nixpkgs>" -A ghcEnv_784 
```
seems to work fine.
