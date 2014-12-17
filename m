From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add a script to add git branches for each channel.
Date: Wed, 17 Dec 2014 12:45:44 +0000
Message-ID: <5362.c67317110@nixpkgs.nixlore.dev>
In-Reply-To: <5362@nixpkgs.nixlore.dev>
References: <5362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5362#issuecomment-67317110
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see I misunderstood what this script does. However, we should not have `channels/*` branches on GitHub, because:
- We cannot prevent people from committing on those branches.
- GitHub will notify people about commits on those branches, so everybody will be spammed multiple times about a change.
- Updating the branches should really be done by the channel mirror script.
