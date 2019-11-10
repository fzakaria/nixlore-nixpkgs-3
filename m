From: "demin-dmitriy" <demin-dmitriy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sublime3: open new link does not work
Date: Sun, 10 Nov 2019 21:47:53 +0000
Message-ID: <73077.c552238095@nixpkgs.nixlore.dev>
In-Reply-To: <73077@nixpkgs.nixlore.dev>
References: <73077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73077#issuecomment-552238095
X-GitHub-Login: demin-dmitriy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@angordeyev This is a problem with `libredirect`, which is nixpkgs-specific hack to rewrite at run-time file paths that application tries to open. (This has nothing to do with Linux internals). It's used rarely that's why this bug wasn't detected earlier.

I think we keep this issue open until it's fixed. Somebody will make MR for `libredirect` (maybe it will be me, maybe even soon) which will fix this issue.
