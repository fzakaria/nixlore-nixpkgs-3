From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] haskell: try to fix #41340
Date: Wed, 06 Mar 2019 21:07:35 +0000
Message-ID: <56608.c470276935@nixpkgs.nixlore.dev>
In-Reply-To: <56608@nixpkgs.nixlore.dev>
References: <56608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56608#issuecomment-470276935
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have an example package where you hit this on Linux?

Not any more. I have a project with 360 recursive Haskell dependencies total, which had hit the limit originally, but some of the previous flag deduplication improvements (see also https://github.com/NixOS/nixpkgs/issues/49206#issuecomment-470275375) brought some integer factor improvements that brought it back under the limit. I expect to hit it again as the project grows.
