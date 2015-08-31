From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixuser: declarative user environments
Date: Mon, 31 Aug 2015 09:58:16 +0000
Message-ID: <9250.c136320836@nixpkgs.nixlore.dev>
In-Reply-To: <9250@nixpkgs.nixlore.dev>
References: <9250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9250#issuecomment-136320836
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, does this actually need to be merged into the Nixpkgs repo? Any reason why it can't work fine in  a branch or a separate repository? I ask because I'm hesitant about merging these kinds of major experimental additions into the Nixpkgs repo, until we're confident that a) we're convinced this is the right approach; and b) we want to commit to maintaining it. (Plenty of examples in the Nixpkgs repo of stuff that ended up bitrotting or only used by one person...)

Technical comment: there is a lot of cut&paste in this PR, in particular `switch-to-configuration.pl` and the systemd modules. That's obviously pretty bad for maintainability.

Also, the PR seems to contain a lot of stuff that has nothing to do with the PR (such a openxpki and the Perl modules).
