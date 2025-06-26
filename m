From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libc: purity problems with `/bin/sh` used to implement `system(3)`
Date: Thu, 26 Jun 2025 08:43:50 +0000
Message-ID: <1424.c3007689893@nixpkgs.nixlore.dev>
In-Reply-To: <1424@nixpkgs.nixlore.dev>
References: <1424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1424#issuecomment-3007689893
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did anything happen during the last decade? It seems the libcs are still using `/bin/sh` to implement `system()`.
Can't we simply follow [what Guix does](https://codeberg.org/guix/guix/src/branch/master/gnu/packages/base.scm#L1005) and replace /bin/sh with a statically-linked bash?
