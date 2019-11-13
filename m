From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin: update to 10.4.1, port test to python
Date: Wed, 13 Nov 2019 20:44:20 +0000
Message-ID: <73064.c553593874@nixpkgs.nixlore.dev>
In-Reply-To: <73064@nixpkgs.nixlore.dev>
References: <73064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73064#issuecomment-553593874
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, the summary is that:

- The bug will affect only users that are currently in 10.4.0
- To my knowledge 10.4.0 is not currently in any stable branch, so no mention in release notes is necessary (but I don't mind a mention to the bug anyway, just in case ^^)
- It would be nice to automatically prevent it (obviously) but:
  - The value to check for is a perfectly valid configuration, and may be wanted by the end user
  - It should be changed only on a very specific upgrade

Considering that, if we're deciding on not doing the migration script, I think the best course of action would be to merge the upgrade as fast as possible, to prevent more people from going to 10.4.0, and hence encountering the bug.
