From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: don't bundle prebuilt docker images
Date: Wed, 07 Aug 2019 19:16:05 +0000
Message-ID: <66225.c519232948@nixpkgs.nixlore.dev>
In-Reply-To: <66225@nixpkgs.nixlore.dev>
References: <66225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66225#issuecomment-519232948
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm I did not verify in depth that they get loaded from the above location or not. But they get only downloaded if the docker executor is used. So it will reduce the size for everybody else.

Also neither [Debian](https://packages.debian.org/sid/amd64/gitlab-runner/filelist) nor [Archlinux](https://www.archlinux.org/packages/community/x86_64/gitlab-runner/) ship them in their packages, so I think it's safe to remove them.
