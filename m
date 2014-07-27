From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] use wrapper to set LUA_PATH variable to fix #3036
Date: Sun, 27 Jul 2014 23:31:02 +0000
Message-ID: <3137.c50289560@nixpkgs.nixlore.dev>
In-Reply-To: <3137@nixpkgs.nixlore.dev>
References: <3137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3137#issuecomment-50289560
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**lethalman** just provided this python example:
  https://nixos.org/wiki/Python#Using_nix-shell_for_development

bjornfor said:

>   "I once tried to do something similar to python, and it was not agreed to be a good solution."

i think with LUA we should do it the way we do for python. when specifying buildInputs there, the PYTHONPATH is set accordingly. for LUA this would be the LUA_PATH and LUA_CPATH if i understand this right.

asking lethalman where the PYTHONPATH is set, he said: 

>  it's in the python interpreter setup-hook
>  https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/3.4/setup-hook.sh
> envHooks gets called for each build input
> https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/setup.sh#L187

hope this helps!
