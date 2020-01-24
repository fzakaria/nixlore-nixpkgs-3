From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 1.29.6 -> 1.30.0
Date: Fri, 24 Jan 2020 16:58:04 +0000
Message-ID: <78413.c578213462@nixpkgs.nixlore.dev>
In-Reply-To: <78413@nixpkgs.nixlore.dev>
References: <78413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78413#issuecomment-578213462
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe you can remove the bundled library before the patching hook runs.
And it would use the system library.

Considered doing this but it seems a bit dangerous to me. There could be problems due to incompatible versions (should normally not be a problem, but who knows...), we would need to add a lot (didn't count them, maybe it wouldn't be that bad) of libraries, and most importantly `resources/app.asar` (which we cannot simply patch) contains references like this one:
```
"libpangocairo-1.0.so":{"link":"node_modules/sharp/vendor/lib/libpangocairo-1.0.so.0.4200.4"}
```
which makes me assume that we cannot simply delete these files (but it might fallback to the system-libraries).

Anyway, I had a look at `pkgs/build-support/setup-hooks/auto-patchelf.sh` and decided to use the `no-recourse` option for now to avoid adding and patching those libraries.

That solution seems to work well so far as we mainly need to patch `signal-desktop`. But I'm open to PRs if someone finds a better solution.

@GrahamcOfBorg test signal-desktop
