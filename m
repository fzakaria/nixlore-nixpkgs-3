From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: mark compileprocess as timeconsuming
Date: Thu, 24 Jan 2019 17:59:02 +0000
Message-ID: <54548.c457294666@nixpkgs.nixlore.dev>
In-Reply-To: <54548@nixpkgs.nixlore.dev>
References: <54548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54548#issuecomment-457294666
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am confident, that it won't break x86_64 and a good portion of these packages are not built at the moment on aarch64 because rustc timeouts.
Would hydra also would read the value from passthru?

This seems to be a property of the underlying derivation instead: 

https://github.com/NixOS/nix/blob/master/src/libstore/parsed-derivations.cc#L88
