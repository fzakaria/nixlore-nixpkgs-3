From: "ryantrinkle" <ryantrinkle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Separate derivation for haskell tests?
Date: Wed, 19 Aug 2015 20:30:43 +0000
Message-ID: <9281.c132772413@nixpkgs.nixlore.dev>
In-Reply-To: <9281@nixpkgs.nixlore.dev>
References: <9281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9281#issuecomment-132772413
X-GitHub-Login: ryantrinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My main concern here is that some test suites are very slow, so even if I might want to run the tests eventually, I don't want development to be blocked waiting for them.  I thought that might be implemented by providing a ".checked" attribute on each Haskell derivation, which would work the same as the underlying derivation, but would require passing the test suite (unless doCheck = false) in order to build.  It would need to depend on the .checked versions of all its dependencies as well.  Also, it would be nice if it kept the test suite output around somewhere.

I don't know of a way to do this without still _building_ the test suite along with the normal package.  However, I think that deferring actually _running_ it should be doable.
