From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UIDs are not assigned for all service module users
Date: Thu, 02 May 2019 21:35:00 +0000
Message-ID: <60732.c488840771@nixpkgs.nixlore.dev>
In-Reply-To: <60732@nixpkgs.nixlore.dev>
References: <60732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60732#issuecomment-488840771
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hold on I wrote that a bit confusingly. Let me retry.

### What problems do we have regarding id's
1. There's nothing that checks conflicts between id's given out with `= null` and `= <number>` (this issue)
    Solutions include:
    1. Make the script that assigns id's check that there are no conflicts or error out otherwise
    2. Reserve different ranges for `= null` and `= <number>`
    3. (partial) Only use `= <number>` in nixpkgs (with number < 400), this would only solve the problem for `= null` in nixpkgs and `= <number>` outside nixpkgs, but the problem is still there for both outside nixpkgs
2. Without changing our approach, we can only give out about 85 more `= <number>` id's in nixpkgs (because number < 400)
    Solutions include:
    1. Use `= null` instead, which is in conflict with 1.iii
    2. Extend the id range to go beyond 400, this is ugly and probably only a temporary solution

Because 1.iii stands in conflict with the best solution for 2 (2.i), I think we should use 1.i, and optimally 1.ii as well.
