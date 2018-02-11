From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pynacl: ignore timeout in tests
Date: Sun, 11 Feb 2018 22:20:36 +0000
Message-ID: <34858.c364794956@nixpkgs.nixlore.dev>
In-Reply-To: <34858@nixpkgs.nixlore.dev>
References: <34858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34858#issuecomment-364794956
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I think this derivation needs to be changed a little more.
According to https://github.com/pyca/pynacl/blob/master/INSTALL.rst#linux-source-build, pynacl ships a copy of the libsodium source. During installation, libsodium is built. However, it would be much nicer to use the libsodium provided by nixpkgs, which is possible using `SODIUM_INSTALL=system`.
However, I can do that in a different PR if you don't want to do it, @va1entin.
