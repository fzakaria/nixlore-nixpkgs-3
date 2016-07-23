From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fusermount suid wrapper not in PATH in builds
Date: Sat, 23 Jul 2016 18:05:32 +0000
Message-ID: <5654.c234731852@nixpkgs.nixlore.dev>
In-Reply-To: <5654@nixpkgs.nixlore.dev>
References: <5654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5654#issuecomment-234731852
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest we close, we should try to avoid suid at all costs. nix will never allow suid bits in the store, since it’s a security risk (and whitelisting is just a workaround of a bad design). cc @cstrahan
