From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Go static compilation is broken
Date: Sun, 14 Jun 2020 11:41:48 +0000
Message-ID: <15399.c643754987@nixpkgs.nixlore.dev>
In-Reply-To: <15399@nixpkgs.nixlore.dev>
References: <15399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15399#issuecomment-643754987
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, this documents a way to still build it with the current setup (and maybe `doc/languages-frameworks/go.xml` would be a more suitable place, as initially suggested in https://github.com/NixOS/nixpkgs/issues/15399#issuecomment-316040592).

I tried teaching the go compiler to know where the static libc is, so all this wouldn't be needed at all (but can't pursue this any further - if anyone could pick this up, I'd appreciate it)

As @zimbatm mentioned, setting `CGO_ENABLED=0` seems to be the better solution, at least as long as we don't need to link to any dynamic libraries. Wherever the docs about this would live, they should cover that solution aswell IMHO.
