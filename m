From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add slic3r, tool used in 3d printing
Date: Wed, 19 Jun 2013 20:07:13 +0000
Message-ID: <614.c19711040@nixpkgs.nixlore.dev>
In-Reply-To: <614@nixpkgs.nixlore.dev>
References: <614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/614#issuecomment-19711040
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@the-kenny Like I said on IRC, I'm fine with you submitting pull request for this.

The reason for me not submitting my slic3r branch is because of the comma decimal separator issue (brokenness!) in the latest slic3r release. I tried to use perl 5.14 but the issue is there too. And I tried to use perl 5.10, but I don't think I got all modules to build (I don't remember).

Let's hope slic3r devs will fix the locale issue and make another release. (We can also try to push on them to fix it!) I think it's best for nixpkgs to package released software, not some git commit in-between releases.

If you have the git skills, I'd suggest rebasing/squashing your commits so they have less "churn". How about squashing all commits into the first "Add slic3r package" commit? I think that makes the code not only easier to review, but it makes nixpkgs history more readable. (Of course, only rebase when things have stabilized and you know the code is correct. I'm a bit of an rebase addict and have been burned before when rebasing too soon.)

FYI, here is my slic3r branch:

https://github.com/bjornfor/nixpkgs/commits/slic3r

I haven't rebased/squashed it yet, because it's still work-in-progress :-)
