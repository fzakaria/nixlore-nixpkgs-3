From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Full support for CHICKEN eggs in Nix
Date: Tue, 28 Oct 2014 11:19:35 +0000
Message-ID: <4682.c60740815@nixpkgs.nixlore.dev>
In-Reply-To: <4682@nixpkgs.nixlore.dev>
References: <4682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4682#issuecomment-60740815
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh wait, I might have misunderstood your question: I'm not aware of any egg downloading code at compile-time. And even if there are some, fetching and installation are decoupled. `chicken-install` can either retrieve eggs with `-r` or build them from a directory. 

It won't try to download anything at build-time (and can't because it respects the proxy settings).
