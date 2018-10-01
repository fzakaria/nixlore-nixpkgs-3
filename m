From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boost fiber: compile error stray '\357' in program
Date: Mon, 01 Oct 2018 20:54:05 +0000
Message-ID: <47537.c426059282@nixpkgs.nixlore.dev>
In-Reply-To: <47537@nixpkgs.nixlore.dev>
References: <47537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47537#issuecomment-426059282
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To build a 32 bit  package on a 64 bit system you can use the `system` argument like: `nix-build -A package --argstr system i686-linux`. This would automatically use all required 32bit libs. If you're looking for multilib on a 64 bit system, I heard it's possible but don't know how. Maybe ask around on IRC.
