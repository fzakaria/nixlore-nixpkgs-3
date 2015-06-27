From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hotfixes for nixos-unstable
Date: Sat, 27 Jun 2015 18:54:50 +0000
Message-ID: <8480.c116118952@nixpkgs.nixlore.dev>
In-Reply-To: <8480@nixpkgs.nixlore.dev>
References: <8480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8480#issuecomment-116118952
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that the breakage in unstable is the real issue, the real issue is that you cannot downgrade the unstable branch that easily. One way would be to do a `nix-channel --rollback` but that kinda sucks, as sometimes a simple `cherry-pick` could save you.

So what I'd like to propose is that each time the channel gets updated to a certain commit, the update script should also add a tag in the branch: `unstable-<date>` or something. This way, one could simply build with the nixpkgs repo clone by checking out a certain commit and cherry-picking the appropriate fix.

---

That's actually what I do if I experience breakage, but I have to manually find out which commit was the last unstable channel update, which is a really long process (or involves a reboot or figgeling around with the store manually - I didn't find an alternative for this by now).
