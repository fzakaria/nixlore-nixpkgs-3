From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Appending text to the version of package to indicate a variation
Date: Tue, 11 Mar 2014 15:53:59 +0000
Message-ID: <1756.c37311937@nixpkgs.nixlore.dev>
In-Reply-To: <1756@nixpkgs.nixlore.dev>
References: <1756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1756#issuecomment-37311937
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding unintended downgrades (upgrades?): those are unavoidable if we ever want to fix this problem. After all, the essence of the problem is that nix-env considers "firefox-27.0.1-with-plugins" and "firefox-27.0.1" different versions of the same package.

However, `git-full` should probably be the default (i.e. it should become `git`, while the other should become `git-minimal` or something like that). Not sure about Firefox and the others.
