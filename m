From: "pschuprikov" <pschuprikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boost headers: not recognized as "system"
Date: Sun, 18 Dec 2016 18:01:05 +0000
Message-ID: <15931.c267836062@nixpkgs.nixlore.dev>
In-Reply-To: <15931@nixpkgs.nixlore.dev>
References: <15931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15931#issuecomment-267836062
X-GitHub-Login: pschuprikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried today both solutions, and it became apparent to me that none of the solutions is complete. This is due to the behavior of `BOOST_ASSERT` ([doc](http://www.boost.org/doc/libs/1_60_0/libs/assert/assert.html)), which expands to `assert` from `assert.h`. 

Thus, I see three options here:
  
  * Define `NDEBUG` (or `BOOST_DISABLE_ASSERTS`) so that `assert` macro does nothing. This may cause some programs using `assert` to stop terminating.
  * Leave as is (with `#line`).
  * Redefine `__FILE__` in a way similar to what I have suggested for `__NIX_FILE__`.
