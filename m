From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs performance regression
Date: Wed, 18 Mar 2015 10:21:48 +0000
Message-ID: <3594.c82879236@nixpkgs.nixlore.dev>
In-Reply-To: <3594@nixpkgs.nixlore.dev>
References: <3594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3594#issuecomment-82879236
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iElectric doesn't mean node packages should be broken. Please revert your reverts, it's not that hydra is not going to fail again even with those reverts. I think it's time to remove the nixos/trunk-combined jobset from hydra? And only leave the nixos/master jobset where there are only tests cc @edolstra . The nixos/master jobset evaluated the same day nixos/trunk-combined failed to evaluate.

@edolstra perhaps change the channel update to not use the trunk-combined/tested success/failure outcome, rather use nixos/master and check if all the jobs of an evaluation were successful.

So that we solve this once for all, hopefully.
