From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lua51Packages builds failing on macOS
Date: Mon, 11 Feb 2019 09:17:19 +0000
Message-ID: <55553.c462260113@nixpkgs.nixlore.dev>
In-Reply-To: <55553@nixpkgs.nixlore.dev>
References: <55553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55553#issuecomment-462260113
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are now 2 versions of lua mpack in nixpkgs, the one from luarocks and the old one. In principle, I shouldn't have added the new one but seems like I made a mistake. If you remove the mpack derivaiton in pkgs/development/lua-modules/generated-packages.nix, it should fix your problem.

 am not familiar with macOS so I could use some help. Luarocks runs this command on macos
```
   if cfg.is_platform("macosx") and rockspec:format_is_at_least("3.0") and target then
      local version = util.popen_read("sw_vers -productVersion")
```
and sw_vers is not in PATH, It should be added for the macOS platform (not sure how). Seems like it is replaced in other packages by:
 ` substituteInPlace certbot/util.py --replace "sw_vers" "/usr/bin/sw_vers"`


Then there is the bad chmod which might be fixed by solving the first problem. 
```
source root is ./mpack-1.0.7-0/libmpack-lua-1.0.7
chmod: --: No such file or directory
```
If not, might be interesting to add a `set -x` or set NIX_DEBUG=8 in the mpack derivation to see where it happens.
