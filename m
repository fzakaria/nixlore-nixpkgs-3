From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adds a service for haveged, the entropy daemon
Date: Fri, 17 Jan 2014 12:22:36 +0000
Message-ID: <1536.c32601424@nixpkgs.nixlore.dev>
In-Reply-To: <1536@nixpkgs.nixlore.dev>
References: <1536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1536#issuecomment-32601424
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you have a hardware RNG device for it to gather from, sure. 

haveged is based on the unpredictability of execution timings on modern cpu architectures, and thusly requires no external hardware. It is fast, and while I probably wouldn't trust its entropy as much as the kernel's default sources, it is a lot better than /dev/urandom. If you have no HWRNG, require more entropy than the kernel produces and can't afford to block waiting for it, haveged may be a good trade-off.

Caveat being that haveged may not function correctly in virtualized environments depending on how the RDTSC is treated.
