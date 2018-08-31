From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell developPackage error: creating directory '/nix/var
Date: Fri, 31 Aug 2018 08:48:16 +0000
Message-ID: <45775.c417597690@nixpkgs.nixlore.dev>
In-Reply-To: <45775@nixpkgs.nixlore.dev>
References: <45775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45775#issuecomment-417597690
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks !
hs.cabal  is a symlink towards /home/teto/mptcpnetlink/hs/netlink-pm.cabal, ie, the netlink-pm.cabal in the same folder (https://github.com/teto/netlink_pm/blob/new/hs/netlink-pm.cabal). Depending on the tool (I don't remember if it's cabal/stack or another one), the name of the .cabal file must adopt different conventions. Either way, I am not sure why developPackage has this constraint. Wouldn't it be possible to search for a *.cabal and warn if there are several.

The symlink is valid
```
$ head /home/teto/mptcpnetlink/hs/hs.cabal                                                                                                                                                                                                       
name: netlink-pm
version: 1.0.0
license: GPL-3
license-file: LICENSE
cabal-version: >= 1.18
build-type: Simple

executable project1
    build-depends: base < 5, netlink
    main-is: daemon.hs
```
but it's cool you could reproduce it with an empty dir.
