From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] new Go support function 'buildGoPackage'
Date: Sat, 31 Jan 2015 16:32:14 +0000
Message-ID: <4222.c72324669@nixpkgs.nixlore.dev>
In-Reply-To: <4222@nixpkgs.nixlore.dev>
References: <4222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4222#issuecomment-72324669
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman I've fixed the problems you pointed out but go.crypto doesn't build anymore, which breaks anything I wanted to do. Doesn't work with Go 1.3 or 1.4

The amount of work that would be involved in keeping buildGoPackage working for different package layouts and the quirks of go build/install is frightening me into considering calling Go too fragile and closing the PR.

All things considered I would prefer to build our own version of 'go build' that reads everything it needs from a builder environment and resolves and installs the way we like, but that not might be practical.
