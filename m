From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ids: Add service user ids
Date: Sun, 24 Aug 2014 10:29:02 +0000
Message-ID: <3746.c53187253@nixpkgs.nixlore.dev>
In-Reply-To: <3746@nixpkgs.nixlore.dev>
References: <3746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3746#issuecomment-53187253
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nobody suggests that users should come up with uids for "each daemon". I'm talking specifically about `tinc`, and it feels perfectly fine to me to have users come up with their own uids for `tinc`. It's certainly a better solution than us guessing some magic number of uids that users will need. If you want a more automatic solution, than IMHO the mechanism used by `nix.nrBuildUsers` is the way to go. But hard-coding 5 user ids for that daemon -- regardless of whether it's used or not -- seems like we're wasting a finite resource for no apparent reason.
