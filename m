From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/security.wrappers: broken on armv7l-linux (-static-pie produces dynamic binary)
Date: Thu, 24 Dec 2026 21:28:17 +0000
Message-ID: <606625.c8046853618@nixpkgs.nixlore.dev>
In-Reply-To: <606625@nixpkgs.nixlore.dev>
References: <606625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606625#issuecomment-8046853618
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm this is unfortunate. As I see it there are several avenues going forward:

- Start blacklisting problematic platforms.
- Fail the build if the resulting binary is not statically linked to avoid a repeat of the problem.

What I don't entirely understand is whether this is a problem entirely in GCC or musl is buggy too.
