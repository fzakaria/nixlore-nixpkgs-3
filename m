From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enable split-output builds for all haskellPackages
Date: Sat, 15 Jul 2017 18:07:33 +0000
Message-ID: <27196.r50194468@nixpkgs.nixlore.dev>
In-Reply-To: <27196@nixpkgs.nixlore.dev>
References: <27196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27196#pullrequestreview-50194468
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't think that this change will do the trick. It assumes that we always have a $doc output, but at least in the case of `git-annex` this is not the case: there is neither doc nor data, so really need to disable split outputs completely.
