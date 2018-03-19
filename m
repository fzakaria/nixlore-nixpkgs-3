From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] Move to libglvnd for OpenGL
Date: Mon, 19 Mar 2018 21:52:53 +0000
Message-ID: <37369.c374393782@nixpkgs.nixlore.dev>
In-Reply-To: <37369@nixpkgs.nixlore.dev>
References: <37369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37369#issuecomment-374393782
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, it's not like this PR solves the need for `LD_LIBRARY_PATH`/`LD_FALLBACK_PATH` on non-NixOS anyway because `driverLink` is NixOS-specific.

Why not? libglvnd is configured to look into non-NixOS paths here: https://github.com/NixOS/nixpkgs/pull/37369/files#diff-9179be247d2ec19fbbf4b85e1ac99692R22 

> And I'd prefer non-NixOS users to simply use drivers built by nix anyway. I.e. the only non-pure thing nix-built binaries would use on non-NixOS would be the kernel.

I doubt that's feasible for anything else except Mesa; I expect proprietary drivers require exactly matching userspace and kernel drivers.
