From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-up: not a python package
Date: Sat, 07 Jan 2017 01:34:06 +0000
Message-ID: <21710.c271052697@nixpkgs.nixlore.dev>
In-Reply-To: <21710@nixpkgs.nixlore.dev>
References: <21710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21710#issuecomment-271052697
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh, I'm removing the tests from the postInstall phase which is before the checkPhase and it works, so aren't the checks run from the source directory and not the target? That means we should be able to blow away those tests at any time. Great idea to do it for all btw!
