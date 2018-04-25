From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slow chromium build is blocking channels
Date: Wed, 25 Apr 2018 20:28:45 +0000
Message-ID: <39476.c384423453@nixpkgs.nixlore.dev>
In-Reply-To: <39476@nixpkgs.nixlore.dev>
References: <39476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39476#issuecomment-384423453
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great, let's try that.  Two different (less elegant) ideas if it doesn't work out:

1. ($$) use dedicated high-performance Hydra builders for these few massive jobs, maybe disposable cloud instances created per job.

2. Split the build into stages internally, each with its own derivation. Stage 1 starts from source, builds some sub-target and outputs a tarball of the build tree for Stage 2,... Not faster but prevents timeouts.
