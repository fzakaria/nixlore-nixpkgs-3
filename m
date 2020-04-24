From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sd-image: use parallel pbzip2 implementation
Date: Fri, 24 Apr 2020 15:51:05 +0000
Message-ID: <85941.c619094100@nixpkgs.nixlore.dev>
In-Reply-To: <85941@nixpkgs.nixlore.dev>
References: <85941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85941#issuecomment-619094100
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@prusnak Hi!

I agree that using bzip2 is counterproductive as it's extremely slow, especially on more constrained HW. I think `pbzip` is okay as a stop-gap, but just using `zstd` is a much better approach that will benefit even single-core systems.

FWIW: I've suggested in the past that we move all our compression to `zstd` as it has amazing ratio and speed.
