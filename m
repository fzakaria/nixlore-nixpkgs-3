From: "cherrypiejam" <cherrypiejam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maintainers/scripts/update-typst-packages: various improvements
Date: Thu, 24 Dec 2026 22:29:45 +0000
Message-ID: <596281.c8048233702@nixpkgs.nixlore.dev>
In-Reply-To: <596281@nixpkgs.nixlore.dev>
References: <596281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596281#issuecomment-8048233702
X-GitHub-Login: cherrypiejam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would've hoped it was excluded from the tarball as it is marked as an ignored directory, and there's some logic in their program for knowing that.

No, only files captured by "exclude" are stripped out in the tarball. We should manually exclude anything in the template path (defined in `typst.toml`) so we still need that part of the excluding logic. Anyway, this PR is still needed so that we don't need to trust the upstream to make sure all packages are loadable + this can serve as a sanity check for our script. I can patch this PR this weekend to exclude any dependency in the template path, if nobody has done so by that time.
