From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell.compiler.ghcjs fails: Expected a type, but Hyperlink has kind * -> *
Date: Fri, 24 Apr 2020 12:50:12 +0000
Message-ID: <84563.c618988960@nixpkgs.nixlore.dev>
In-Reply-To: <84563@nixpkgs.nixlore.dev>
References: <84563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84563#issuecomment-618988960
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, the Hydra search results just loaded.

I *think* this is the GHCJS build on nixpkgs `master`:

https://hydra.nixos.org/job/nixpkgs/trunk/haskell.compiler.ghcjs.x86_64-linux

It looks like this was the last successful build:

https://hydra.nixos.org/build/113124707

This was the first failure build after this success:

https://hydra.nixos.org/build/113640150

You might have to first look to see if that failure is the same one you're seeing locally.  If it is, then you could try `git bisect` to figure out what commit caused it.

If that failure is not the same one you're seeing locally, then I'm not sure the best way to go about figuring out what broke it.
