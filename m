From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld-wrapper incurs 10 second overhead per link for large projects
Date: Wed, 26 Jul 2017 13:33:37 +0000
Message-ID: <27609.c318054117@nixpkgs.nixlore.dev>
In-Reply-To: <27609@nixpkgs.nixlore.dev>
References: <27609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27609#issuecomment-318054117
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra 

> If we're going the C++ rewrite route, we should rewrite the entire ld-wrapper in C++

Well, we cannot use it in the first bootstrapping stage then, unless we include it in the bootstrap tools.

> patch binutils

I like this. Make it a flag, and we can perhaps upstream it? @orivej's should be merged as a stop-gap no matter what, however.
