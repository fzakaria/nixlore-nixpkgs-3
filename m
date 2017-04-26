From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add a fake uname implementation to the Linux stdenv (that returns hardcoded values)
Date: Wed, 26 Apr 2017 17:11:27 +0000
Message-ID: <25240.c297479187@nixpkgs.nixlore.dev>
In-Reply-To: <25240@nixpkgs.nixlore.dev>
References: <25240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25240#issuecomment-297479187
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if blacklisting is a good idea, but we could use @aszlig's seccomp patch for Nix to make the uname syscall return a different value. This would compensate for the lack of a `personality()` for ARMv6.
