From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openiscsi: 2.0-873 -> 2.0-877
Date: Fri, 23 Nov 2018 15:24:05 +0000
Message-ID: <50873.c441267362@nixpkgs.nixlore.dev>
In-Reply-To: <50873@nixpkgs.nixlore.dev>
References: <50873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50873#issuecomment-441267362
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zaninime I tried to build the package locally. Both versions, the latest release and the latest commit, failed because of unresolved symbols originating from `libsystemd`. Adding `-lsystemd` to the `NIX_LDFLAGS` fixes the problem for both versions. With the changes mentioned above we would be ready to merge it.
