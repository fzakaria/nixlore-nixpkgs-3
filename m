From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clingcon: init at 3.3.0
Date: Fri, 21 Feb 2020 22:28:25 +0000
Message-ID: <80719.c589863837@nixpkgs.nixlore.dev>
In-Reply-To: <80719@nixpkgs.nixlore.dev>
References: <80719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80719#issuecomment-589863837
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Which documentation is meant here?

If someone makes a PR that _changes_ something substantial in NixOS, he might need to make changes to documentation. In the very frequent case of a new package there's no need to update documentation.

> - No package depends on this newly introduced package, nor does this change introduce any modifications to existing packages
> - Running this command throws an error for me

Yea this [ ] is kind of confusing. In general, as a contributor, you don't really need to tick all of those boxes, just tick what ever you feel is necessary and reviewers will generally cooperate. For new pacakges (or updates) what's most important is:

[ ] Tested execution of all binary files

And if you use Linux / NixOS, please build the package in a sandbox, (as it is by default with `nix-daemon`).
