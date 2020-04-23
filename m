From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/dnscrypt-wrapper: use dnscrypt-proxy1
Date: Thu, 23 Apr 2020 23:59:37 +0000
Message-ID: <85900.c618730209@nixpkgs.nixlore.dev>
In-Reply-To: <85900@nixpkgs.nixlore.dev>
References: <85900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85900#issuecomment-618730209
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, this was removed in #78543.

Personally, I'm not sure how I feel about re-packaging a security-sensitive codebase in a memory-unsafe language that's been abandoned by the original owner and hasn't been actively maintained since; a single flick of the scrollbar on the [forked repository](https://github.com/dyne/dnscrypt-proxy/commits/master) gets you back into commits from the original author in 2017, and at least one of the security fixes since seems to have only happened because the [original author dropped in to patch them](https://github.com/dyne/dnscrypt-proxy/pull/6), so I don't think it's a great idea to encourage using it over the new version.

It seems it's only used for [key rotation](https://github.com/NixOS/nixpkgs/blob/c8be03f8297a5f898d6d143038831db03dd1414c/nixos/modules/services/networking/dnscrypt-wrapper.nix#L55-L75); would it be difficult to port this to using dnscrypt-proxy2 instead?
