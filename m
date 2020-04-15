From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containerd: fix --version output
Date: Wed, 15 Apr 2020 06:21:57 +0000
Message-ID: <85269.c613840715@nixpkgs.nixlore.dev>
In-Reply-To: <85269@nixpkgs.nixlore.dev>
References: <85269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85269#issuecomment-613840715
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, it turns out I was blind; for some reason I mis-remembered that overriding some makefile variables would prevent the assignment from being evaluating, but others it wouldn't.

It turns out that's wrong, and I can just set `make REVISION=....` to avoid it calling git entirely.

Well, that makes this PR much simpler. One second ...
