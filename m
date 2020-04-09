From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fish: generate autocompletions from man pages
Date: Thu, 09 Apr 2020 19:09:18 +0000
Message-ID: <56446.c611703116@nixpkgs.nixlore.dev>
In-Reply-To: <56446@nixpkgs.nixlore.dev>
References: <56446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56446#issuecomment-611703116
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fundamentally a tradeoff between noise and performance on incremental package additions to the environment - creating completions for everything in Python takes a significant amount of time which I did not want to burden every new package installation with.
There is indeed no option to disable the generation because the generated completions shouldn't have a negative effect given they have a low priority.
If others find as well that the noise when initially building a system is too high to tolerate it could be worth the UI complexity of adding a toggle. If not, you might just (which reminds me we don't really have a good mechanism for that) want to patch the module to disable the generation.
