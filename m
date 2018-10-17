From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Openafs security updates
Date: Wed, 17 Oct 2018 15:26:05 +0000
Message-ID: <48571.c430674164@nixpkgs.nixlore.dev>
In-Reply-To: <48571@nixpkgs.nixlore.dev>
References: <48571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48571#issuecomment-430674164
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### RFC
In the current PR I just advanced the compatibility bound to the next kernel major version. This means the package upgrade will break at the user side when that kernel becomes the default on their machine. In the PRs before, I removed the upper compatibility check with every upgrade, so that it fails loud and early with the appearance of a new kernel, long before it becomes the default on end user machines.

Which is the better way to do things? Failing early can be an annoyance, too, because openafs normally needs some weeks (even months) to become compatible with the latest kernel release.
