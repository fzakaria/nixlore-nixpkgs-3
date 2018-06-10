From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pull requests becoming stale
Date: Sun, 10 Jun 2018 15:30:16 +0000
Message-ID: <41793.c396057982@nixpkgs.nixlore.dev>
In-Reply-To: <41793@nixpkgs.nixlore.dev>
References: <41793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41793#issuecomment-396057982
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reminder bot looks ok to me. I'd also like to have the mention bot back, I used to use it mentions as a criteria in filtering and it worked pretty well, now I have to use keywords instead. Why did it get nuked?

OfBorg could also just schedule PRs for automatic merging if they have some :+1:/LGTMs and no :-1:/Objections from trusted users.

E.g.:

1)

  OP> Here's a PR.
  OfBorg> Blame information suggests @TrustedUser and @AnotherTrustedUser as reviewers.
  TrustedUser> LGTM.
  AnotherTrustedUser> LGTM.
  OfBorg> All checks pass, got 2 positive reviews. Scheduled for merge on YYYY-MM-DD unless someone objects.
  [YYYY-MM-DD 00:00]
  OfBorg> Merging today at 23:59 unless someone objects.
  [YYYY-MM-DD 23:59]
  OfBorg> Merged.

2)

  OP> Here's a PR.
  OfBorg> Blame information suggests @TrustedUser and @AnotherTrustedUser as reviewers.
  TrustedUser> LGTM.
  AnotherTrustedUser> LGTM.
  OfBorg> All checks pass, got 2 positive reviews. Scheduled for merge on YYYY-MM-DD unless someone objects.
  YetAnotherTrustedUser> Objection!
  OfBorg> Merge unscheduled. This PR is stalled.
  ... some discussion ...
  ... some changes ...
  [week after last update]
  OfBorg> This PR now conflicts with PR #XXX recently merged to master, please rebase onto REVISION to continue.
  ... rebase ...
  ... some more discussion ...
  [week after last update]
  OfBorg> All checks pass, got 2 old positive reviews, 1 old negative review. This PR is stalled.
  TrustedUser> Still LGTM.
  AnotherTrustedUser> Still LGTM.
  OfBorg> All checks pass, got 2 positive reviews, 1 old negative review. This PR is stalled.
  YetAnotherTrustedUser> Well, fine, LGTM, I guess.
  OfBorg> All checks pass, got 3 positive reviews. Scheduled for merge on YYYY-MM-DD unless someone objects.
  [YYYY-MM-DD 00:00]
  OfBorg> Merging today at 23:59 unless someone objects.
  [YYYY-MM-DD 23:59]
  OfBorg> Merged.

This will create pressure to review things.
