From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] linuxPackages.nvidiaPackages: build each driver in a scope, expose the userspace tools without a kernel
Date: Tue, 13 Oct 2026 16:24:43 +0000
Message-ID: <570177.r5504770573@nixpkgs.nixlore.dev>
In-Reply-To: <570177@nixpkgs.nixlore.dev>
References: <570177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570177#pullrequestreview-5504770573
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261013162443.PEzHzWwFM62nD7i96NJK9bt7RjU4OOg_eojmo-M0zI0@z>

Changes requested.

Ok some thoughts:
- Overall the changes look sensible, although this PR also contains a bunch of changes unrelated to the PR itself. Even if those changes make sense.
- The same feedback from #519313 applies here, why is #566223 part of this change?
- I'm curious what the reasoning behind this change is. Because from my POV this doesn't really improve the maintainability of the code. Especially since it has to try and maintain compatibility.
  - I'll add that I'm personally starting to lean towards the "burn it down and start over sensibly" camp with regards to the implementation. But that needs to be prototyped out-of-tree.
- It does highlight a number of other packages that really shouldn't be depending on the specific nvidia driver. I'm honestly not sure there are any non-kernel package that would need to directly link with the nvidia driver directly....
