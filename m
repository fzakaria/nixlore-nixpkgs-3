From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix no longer loads channel or cache
Date: Thu, 31 May 2018 15:11:44 +0000
Message-ID: <41312.c393563296@nixpkgs.nixlore.dev>
In-Reply-To: <41312@nixpkgs.nixlore.dev>
References: <41312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41312#issuecomment-393563296
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's clearly no good!

Not sure what'd cause that, I assume you are still experiencing the problem? ("hopefully"?)

If so, can you try running with however-many "-v"s are needed to get libcurl debug logging (I admit I usually just do "-vvvvvvvvvv")?  Perhaps also using the `curl` tool directly as well?

And nix-channel/etc should be 2.0.4, but can you double-check the versions (store paths?).

And just to check--when those timeouts are reached do they seem to match "wall time" roughly? First few might be hard to judge but the longer ones should be possible to determine if they're firing much too quickly or not.  I've been seeing issues with the bump to curl 7.60 re:nix and timeouts so just want to check. :).
