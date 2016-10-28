From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: disable PaX mprotect() hardening
Date: Fri, 28 Oct 2016 18:01:16 +0000
Message-ID: <19953.c256987523@nixpkgs.nixlore.dev>
In-Reply-To: <19953@nixpkgs.nixlore.dev>
References: <19953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19953#issuecomment-256987523
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, it seems sad to disable this on all of ruby because of one ruby project. I'd feel more comfortable if we had a better understanding of what leads to it needing the exception.

Edit: typically you need this sort of thing for JIT compilation and the like, but I didn't think ruby did that. Is that wrong? It seems like in most cases, you don't need to change writeable memory to be executable unless you're doing something like JIT, and it seems extra weird that a single project would be doing that.
