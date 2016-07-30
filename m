From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit: support specifying location of public keys for ssh transport
Date: Sat, 30 Jul 2016 10:07:33 +0000
Message-ID: <4004.c236357102@nixpkgs.nixlore.dev>
In-Reply-To: <4004@nixpkgs.nixlore.dev>
References: <4004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4004#issuecomment-236357102
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> src = pkgs.fetchgitPrivate /path/to/.ssh/config {

You mean it’s okay if that’s an argument, since `fetchgitPrivate` will only be used from private nix files?
I guess that’s nice.

``` nix
let
   myGit = fetchgitPrivate "${myuser.home}/.ssh";
   myGithub = set: fetchFromGitHubPrivate "${myuser.home}/.ssh" ({ owner = "me"; } // set);
in
```

`fetchFromGitHubPrivate` should exist, too. And maybe all other flavors of `fetchFoo`.
