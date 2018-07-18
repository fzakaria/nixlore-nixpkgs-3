From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: `No module named pkg_resources` in develop mode
Date: Wed, 18 Jul 2018 16:00:10 +0000
Message-ID: <40971.c405983685@nixpkgs.nixlore.dev>
In-Reply-To: <40971@nixpkgs.nixlore.dev>
References: <40971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40971#issuecomment-405983685
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak check the shebang of `gvm-cli`. You'll see it points to the non-wrapped Python executable. That's why it is not working. At some point, `setuptools` replaces the generic shebang with an absolute one, and for that it tries to determine the location of the interpreter. Clearly it does not consider the wrapped one.

I for one have no intention in looking into this as the supported way of working is "write a nix expression", but maybe someone else does.

Also, I don't think this is the same issue as reported by @teto despite the same error message.
