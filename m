From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: "meta" packages for util-linux, procps, and nettools
Date: Tue, 03 Apr 2018 18:57:38 +0000
Message-ID: <25188.c378359370@nixpkgs.nixlore.dev>
In-Reply-To: <25188@nixpkgs.nixlore.dev>
References: <25188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25188#issuecomment-378359370
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose the question is where do these come from? musl doesn't include them, is this something that should be provided as part of our "libc" abstraction or gathered elsewhere?

i was asking about Darwin (or any other platform, really), in case the answer helped inform the design used to address this.

---------

EDIT:

> glibc should be in the stdenv right? It would be good to put these in the macOS stdenv as well though for consistency (or more controversially, remove it from the Linux stdenv). If we can get away with explicitly listing them, they can probably go in unix-tools.nix.

It's not in the stdenv unless it's the libc you're using? At least that's how it is with musl...
