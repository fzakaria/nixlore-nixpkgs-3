From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] grsecurity improvements
Date: Wed, 14 May 2014 01:07:31 +0000
Message-ID: <1187.c43031920@nixpkgs.nixlore.dev>
In-Reply-To: <1187@nixpkgs.nixlore.dev>
References: <1187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1187#issuecomment-43031920
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we _please_ get this back on a Hydra jobset and integrating, now that 14.04 is behind us? This PR is starting to get way overdue if you ask me, and it's a large toolchain update, so we have to eat it at some point. The inability to mark binaries to lift some restrictions is absolutely **crippling** grsecurity use for NixOS in practice, and everything past this dpends on it - there is a _lot_ of software that needs it, as you can see, and it's difficult to e.g. experiment with equipping RBAC policies when so much software just doesn't work.

And yes, it should be the responsibility of grsecurity maintainers/users to fix packages and equip them with any proper markings, RBAC policies or otherwise to enhance their security - but I can't start doing that until this PR is mainlined. :) And then once I do, hopefully more people will be able to use it easily as a regular kernel - just in case there's a pesky [3 line change needed](https://git.kernel.org/cgit/linux/kernel/git/gregkh/tty.git/commit/?h=tty-linus&id=4291086b1f081b869c6d79e5b7441633dc3ace00) in a codebase of +15,000,000 lines for a [publicly available root exploit](http://bugfuzz.com/stuff/cve-2014-0196-md.c) or something.
