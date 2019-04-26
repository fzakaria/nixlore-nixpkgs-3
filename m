From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: General problems with environment variable wrappers
Date: Fri, 26 Apr 2019 19:16:25 +0000
Message-ID: <60260.c487170622@nixpkgs.nixlore.dev>
In-Reply-To: <60260@nixpkgs.nixlore.dev>
References: <60260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60260#issuecomment-487170622
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#60229 is a particular recent manifestation of some of the problems outlined here - when the program restarts itself it calls the wrapper so the wrapper does all the adjustments after they were already done. In that specific case the problem is actually adding already-added command line arguments, but it must also be adding to environment variables `GI_TYPELIB_PATH`, `LUA_PATH` and `LUA_CPATH` redundantly.

I see that the current shell wrappers already set `argv[0]` to the proper program name (of the wrapper) trying to hide the existence of the wrapper, but that apparently does not affect the process name in the process list (I am guessing that is based on the name of the actual executable).

Maybe fiddling with `argv[0]` is a bad idea (considering this Awesome problem) and the wrapper should just call the executable with its nix store path (whether or not the wrapper is part of the package or made by the environment)? Is there a reason wrappers are currently setting `argv[0]`? Is it only so that the command line is preserved, if someone looks at it in the process list?
