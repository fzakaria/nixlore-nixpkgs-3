From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update from 16.03 to 16.09, problems with /var/setuid-wrappers
Date: Wed, 08 Mar 2017 12:03:02 +0000
Message-ID: <19862.c285023448@nixpkgs.nixlore.dev>
In-Reply-To: <19862@nixpkgs.nixlore.dev>
References: <19862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19862#issuecomment-285023448
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The more I think about this the I'm leaning towards adding an entry to the release notes for now. re-sourcing `/etc/profile` or logging out and in again doesn't seem like an undue burden after an os upgrade with sudo. Still suboptimal though!

In general it'd be useful to have a mechanism that re-sources the environment after a `switch`, no matter how that `switch` was executed. `direnv` solves that by running a no-output function when rendering the prompt, but it seems heavy to opt-in every user to a mechanism like that.

For this specific case we also have a chicken-and-egg problem, because we can't deliver a fix that will arrive in users' open shells before they do the os upgrade.
