From: "deadloko" <deadloko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtcreator 4.9.1 -> 4.10.0
Date: Tue, 05 Nov 2019 05:19:39 +0000
Message-ID: <70573.c549666893@nixpkgs.nixlore.dev>
In-Reply-To: <70573@nixpkgs.nixlore.dev>
References: <70573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70573#issuecomment-549666893
X-GitHub-Login: deadloko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I know I'm sounding like a broken record but if the default value of withClangPlugins were false, we could add qtcreator to the (new to me) r-ryantm updater and get qtcreator to update itself more periodically. When I sent the PR 3 months back, it had been stale for a year...
> 
> I don't think `withClangPlugins` is the problem here.
> 
> Looking at the r-ryantm's logs at https://discourse.nixos.org/t/nixpkgs-update-r-ryantm-logs/1464/44 I see:
> 
> ```
> 2019-11-02T23:50:08 qtcreator 4.9.1 -> 4.10.1
> 2019-11-02T23:50:14 FAIL Old version not present in master derivation file.
> ```
> 
> This was thrown from https://github.com/ryantm/nixpkgs-update/blob/master/src/Nix.hs#L242
> It seems like the problem is that the bot is not able to see string "4.9.1" because the version is concatenated from two bits "4.9" and "1":
> https://github.com/NixOS/nixpkgs/blob/02fb0b9b2aac42571c9c2a782d955e3bfecea07e/pkgs/development/tools/qtcreator/default.nix#L26
> 
> What needs to be done (as a first step at least) is `version = "4.9.1"` should be defined first and the value of `baseVersion` has to be derived from it.

What is the proper way to do it? I still have little expirience in nix DSL, something i have in mind:
```
nix-repl> version = "4.10.0"                                                                                                          

nix-repl> baseVersion = "${builtins.elemAt (builtins.splitVersion(version)) 0}.${builtins.elemAt (builtins.splitVersion(version)) 1}"

nix-repl> baseVersion
"4.10"

```
