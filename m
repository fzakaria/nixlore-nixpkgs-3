From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix letsencrypt
Date: Mon, 02 Sep 2019 12:38:13 +0000
Message-ID: <60219.c527132917@nixpkgs.nixlore.dev>
In-Reply-To: <60219@nixpkgs.nixlore.dev>
References: <60219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60219#issuecomment-527132917
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp Hmm, yeah, I see why my setup is causing the warning now. My config predates `services.nginx.virtualHosts.<name>.enableACME` existing, so the link between the acme webroot and the nginx one was manually defined, and the ownership of that portion of the directory tree ended up being a little odd. I'll change it to use the newer stuff, which is nicer, so that's good.

@aanderse Sure, I can detail the reasoning a bit: essentially, I keep any service-related data that is worth backing up* under a directory tree rooted at `/srv`, which simplifies administration in a few ways (e.g. I don't have to back up different service directories per-server, I can configure filesystem/disk-related stuff for all relevant service data on a system in a single place).

`/var/lib` doesn't qualify for this by because it is just generically for service/application state, not specifically for stuff I consider valuable, meaning it inevitably ends up containing a bunch of random stuff I don't care about and don't want consuming backup space. The semantics don't match up.

Could I use a symlink? Often. But then I have more problems:
- If I decide to manually create the symlink, I now have to remember to do that if I am ever moving or replicating this configuration elsewhere.
- If I decide to write a service or activation script or something else to ensure the symlink exists, I then have to test that, ensure it has the appropriate dependencies, and try to cover any edge cases that might come up.
- I can always symlink from `/srv/<something>` to elsewhere, but I can't always do the reverse -- the application in question may not like being given a symlink in its path, for one reason or another, so instead I'd have to use a bind mount (which then has its own potential issues).

Pointing the service in question directly to the directory I actually want it to use is always going to be the better option.

*: By "worth backing up", I mean "not trivially reproduceable". LE certs fall under this classification because acquiring them is rate-limited, so having to recreate them en masse would potentially be problematic. Combine that with HTTP Strict Transport Security and you could end up with effectively inaccessible domains for a while.
