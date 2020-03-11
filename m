From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust Application Migration to fetchCargoTarball Implementation
Date: Wed, 11 Mar 2020 21:41:07 +0000
Message-ID: <79975.c597892105@nixpkgs.nixlore.dev>
In-Reply-To: <79975@nixpkgs.nixlore.dev>
References: <79975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79975#issuecomment-597892105
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this is not the first time where those fixed-output hashes need to be recomputed when backporting and IMHO every maintainer who backports patches should ensure that the hashes are correct.

Ah ok, as long as maintainers are aware that they can't just cherry-pick-and-push.  If they go through a pull request and CI though it should fail safely, or if they try to build it.  This just takes ~5 minutes, which is a lot more than the ~30 seconds a cherry-pick may take, but in the grand scheme of things not a big deal. Let's leave it until 20.09 then; LMK if there's somewhere we should communicate this to maintainers for 20.03 backports, though it sounds like they're in the habit of checking this anyways.

> Also, what if one of the next cargo versions we'll have on unstable changes some behavior that doesn't break anything, but will result in different hashes? (we had this issue about a year ago after a cargo-vendor update for instance).

This is a big fear of mine, and would really suck. However, a lot of what this ticket is doing is making it easier to mirror / download / transfer the `cargoDeps` package *without* having to build it with Cargo itself.  Since it's no longer a recursive fixed-output derivation, it shows up in the content-addressed source tarball mirror https://tarballs.nixos.org, so even users who aren't using the binary cache can pick it up, and even users who aren't using the hashed mirror can just download the tar.gz file and put it into the store or on an FTP server.  

All of the above just reduces the blast radius and mitigates damage if Cargo screws us, though; it doesn't solve the root problem.  I'm hoping that Cargo is well-behaved enough that this never happens, or only happens once every couple years and is manageable ... is there a ticket about the cargo vendor update issues that I can check out to see how we've dealt with this in the past?
