From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages: Apply packageOverrides package-by-package
Date: Mon, 19 Oct 2015 21:20:00 +0000
Message-ID: <9400.c149350774@nixpkgs.nixlore.dev>
In-Reply-To: <9400@nixpkgs.nixlore.dev>
References: <9400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9400#issuecomment-149350774
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on the existing comment, I think the `packageOverrides` function should rely on `super` instead of `self`.  If you can separate the merge function in a separate commit, I think this would be a net improvement which would not be blocked by the changed behaviour of `packageOverrides`.

Also, even if I think this merging function makes sense, I do think that it might be terrible in terms of memory consumption, as we would have a new version of the `pkgs` attribute set for each overridden package, while we only care about the intersection of the package arguments with the new set of packages.
