From: "dingxiangfei2009" <dingxiangfei2009@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-prefetch-url cannot be called in buildPhase
Date: Fri, 06 Jul 2018 05:28:08 +0000
Message-ID: <43093.c402929760@nixpkgs.nixlore.dev>
In-Reply-To: <43093@nixpkgs.nixlore.dev>
References: <43093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43093#issuecomment-402929760
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is expected behaviour under construct, but it is not a reasonable one. One write a derivation that does not concern about the build platform, yet it yields different build results on different build platforms. We should either let `nix-prefetch-url` fail across all build platforms when it is called during the build of any derivation, or this call should be allowed across all build platforms.
