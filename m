From: "errge" <errge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libc: set the 'zonedir' from tzdata package
Date: Tue, 06 May 2014 12:10:14 +0000
Message-ID: <2447.c42294596@nixpkgs.nixlore.dev>
In-Reply-To: <2447@nixpkgs.nixlore.dev>
References: <2447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2447#issuecomment-42294596
X-GitHub-Login: errge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti: I'd like to ask you to think about this for 5 mins and reconsider your decision.  Maybe we won't be able to convince you even after that and then that's it, but...

tzdata is updated less frequently than glibc and we already have branches on github/nixos/nixpkgs to handle changes that are triggering rebuilds together.

While on the other hand, I personally love Nix and NixOS, because it handles dependencies correctly and purely.  And here you propose that we should just ignore the glibc -> tzdata dependency and leave it to the user to handle it somehow.  With this proposal you break scripts that work on _every other GNU/Linux distribution_.  The API is to set TZ.  Everywhere else if you set TZ, then stuff just works.  I'd like to have the same for NixOS.

Your proposal to "just leave it to the user to set it correctly in the scripts" is not very helpful, because the user then has to figure out what to set it to.  Given, that NixOS is not the most popular distro yet, I don't really think that people will do this kind of workarounds in their scripts just for NixOS's sake when writing the script elsewhere.  And even if we force them to do it when finally moving the system to NixOS, this searching for tzdata will have to be duplicated in the users' scripts.  It would be trivial and clear to just provide this dependency and make it so that glibc just finds the correct tzdata.

Also, the debugging user has to be quite clever, because currently TZDIR is set on login shells, but not in cron for example.  So the same script works in the shell, but not in cron.  Or if some security conscious framework clears all the envvars and then runs the provided script, then TZDIR is gone too.  When this problem arises, the user has to be a unix guru to debug the issue and come up with the fix.  I know that this is currently true for anything regarding NixOS, but still, this could be fixed.

The only counterargument that you've given us is about build times and download costs.  But we already refuted that by saying that glibc is updated more frequently than tzdata, anyways.  After that you just said "I prefer to have no dependency between glibc and tzdata" without further justification.  I can accept your decision, but I think it mainly comes from you never hitting this issue in a system.  We did and would like to have a proper fix and I really don't see the harm.
