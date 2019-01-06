From: "sphaugh" <sphaugh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: _module.args.name gets merged on assignment
Date: Sun, 06 Jan 2019 16:15:47 +0000
Message-ID: <53458.c451753900@nixpkgs.nixlore.dev>
In-Reply-To: <53458@nixpkgs.nixlore.dev>
References: <53458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53458#issuecomment-451753900
X-GitHub-Login: sphaugh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst Sure, let me see if I can provide a MWE so people can play with it. The root cause is in the issue description, though, afaict.

https://github.com/furrycatherder/mwe-nixpkgs-53458

This configuration:
```
{ config, lib, ... }:
{
  has."sensei" = { item = "chicken katsu"; };

  wants."jonas" = config.has."sensei";
}
```
```
nix-repl> mwe = import (fetchGit { url = "https://github.com/furrycatherder/mwe-nixpkgs-53458"; ref = "master"; })

nix-repl> mwe
fetching Git repository 'https://github.com/furrycatherder/mwe-nixpkgs-53458'warning: no common commits
{ config = { ... }; options = { ... }; }

nix-repl> mwe.config.wants.jonas
{ _module = { ... }; factoid = "senseijonas wants chicken katsu"; item = "chicken katsu"; }
```
