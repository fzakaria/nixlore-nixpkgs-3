From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssh: ensure sshd works with alternative allocators
Date: Wed, 02 Dec 2026 23:04:15 +0000
Message-ID: <590565.c7361525665@nixpkgs.nixlore.dev>
In-Reply-To: <590565@nixpkgs.nixlore.dev>
References: <590565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590565#issuecomment-7361525665
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202230415.w623IVGQHmLhuPwuvQNE0cSm3fVVItAU1QuH7q4eUwk@z>

I'm glad to see work on getting Fil-C working better across NixOS! I'm keen to experiment with this some time.

> I also tried running the NixOS tests under scudo / mimalloc, they both passed even before the patch. So unsure what exactly causes jemalloc to hit this, and not the others.

If using MAP_NORESERVE breaks some applications, then I can see why other allocators might end up avoiding it.

> given the upstream report hasn't had any response in nearly 3 years

Patches get missed for all sorts of reasons, it could be worth a retry.

Weakening the seccomp filter to permit a hardening flag feels defensible. The flag should probably be guarded, and in some way that doesn't have 2^n branching.

> Unsure if this is worth the burden of carrying a long-term patch for

Yes, I'm not keen on carrying patches in nixpkgs, especially for privileged services.

I'd love to see an upstream attempt, since it helps avoid us maintain patches, and also works towards allocator devs being able to use MAP_NORESERVE.
