From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] haskell: try to fix #41340
Date: Sat, 02 Mar 2019 19:15:13 +0000
Message-ID: <56608.c468951008@nixpkgs.nixlore.dev>
In-Reply-To: <56608@nixpkgs.nixlore.dev>
References: <56608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56608#issuecomment-468951008
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah there is definitely still a limit, but I don't think we ever hit it before 18.03. My understanding is this was a regression that only came up by 18.03. I think we can fix it by just eliminating all duplication, and I believe this haskell stuff cut it down by ~30%.

But, I'm also very skeptical of your claim that it has to be under 128KB. If true, that would mean that the Linux + GCC actually has a lower maximum argument count than macOS. In practice, I think I've only seen Linux hit it on Linux when we were still getting the 6x duplication. Almost every time this breaks macOS before it breaks Linux.
