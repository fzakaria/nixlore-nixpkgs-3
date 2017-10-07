From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Automatically generate LUA_PATH
Date: Sat, 07 Oct 2017 16:41:09 +0000
Message-ID: <29957.c334948266@nixpkgs.nixlore.dev>
In-Reply-To: <29957@nixpkgs.nixlore.dev>
References: <29957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29957#issuecomment-334948266
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of course the f was teh whole `f = ps: [ ps.en ]` while for some reason I had only retained the  `[ps.en]` part :/ Sorry for being dense. 
So far, I test with `nix-shell -p 'lua52Packages.lua.withPackages(ps: with ps; [ cjson ])' --show-trace -I nixpkgs=$HOME/nixpkgs2 -K` and cjson2lua seems correctly wrapped with valid LUA_PATH (wrap.sh generates a valid LUA_PATH).
My last problem is the same as before, aka LUA_PATH doesn't get exported in the shell, unlike PYTHONPATH (the lua binary is not wrapped, as it seems to be the case for python). I think in the python3 case, setup-hook.sh does the export (  `addToSearchPathWithCustomDelimiter : PYTHONPATH $1/@sitePackages@`)  but I wonder how it finds the libraries ? In my case, a similar lua/setup-hook.sh is run and can't find the cjson folder as it's not in the buildInputs. 

I believe I could make it work with adding a setupHook in lua/wrapper.nix but it's a passthru so that's not a good solution. I believe I should be able to export LUA_PATH as PYTHONPATH is exported but I am not sure how it does. I wish I could run the seup.sh with "set -x" but that would recompile everything I think :s
