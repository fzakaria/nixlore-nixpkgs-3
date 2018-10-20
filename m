From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport 18.09] nextcloud module: init
Date: Sat, 20 Oct 2018 20:04:02 +0000
Message-ID: <47859.c431613840@nixpkgs.nixlore.dev>
In-Reply-To: <47859@nixpkgs.nixlore.dev>
References: <47859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47859#issuecomment-431613840
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samueldr Could you confirm whether this is wanted or not?

From my reading of the diff, the risky changes are:
 * Addition of the `nextcloud.nix`: no risk of
   backwards-incompatibility, everything is gated on the `enable` option
 * [Changes to nginx](https://github.com/NixOS/nixpkgs/pull/47859/files#diff-795fa65a7c41a479084de826e4e2e65c),
   likely the part with the highest risk of avoidable
   backwards-incompatibility, it appears to reorder the `location {}`
   blocks in the nginx config
 * Addition of tests… things I think we do want :)
 * Bump of the nextcloud package: this part will certainly be
   backwards-incompatible, but you mentioned that we'd want to bump it
   anyway at the next security update, and so might as well do it
   now. Now, nextcloud 13 appears to still receive updates even now that
   nextcloud 14 is out (cf. the dates in the
   [changelog](https://nextcloud.com/changelog/)), so this part may
   potentially be replaced by a bump to 13.0.7.
