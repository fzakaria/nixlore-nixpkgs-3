From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stable upstream branch?
Date: Fri, 14 Jul 2017 14:45:13 +0000
Message-ID: <27385.c315378037@nixpkgs.nixlore.dev>
In-Reply-To: <27385@nixpkgs.nixlore.dev>
References: <27385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27385#issuecomment-315378037
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You may use a similar workflow yourself without changing the one of nixpkgs:

1. Start a branch on `git merge-base master release-17.03` and keep adding your changes there continually.
2. Maintain another branch as a merge of your branch with `release-17.03` (re-merged periodically).  This is the nixpkgs you want to evaluate.
3. Upgrade to 17.09: `git merge $(git merge-base master release-17.09)` to your branch.

I expect this would work reasonably if your changes don't (much) conflict with changes introduced in stable branches after they've been cut, i.e. when (2) is easy.  BTW, if your changes tend to conflict a lot with changes done on stable branches, you will probably have a hard time upgrading to next stable, whatever approach you choose.
