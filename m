From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rewindvm: init at 0.20.0
Date: Sun, 20 Dec 2026 02:18:03 +0000
Message-ID: <604425.c7878880988@nixpkgs.nixlore.dev>
In-Reply-To: <604425@nixpkgs.nixlore.dev>
References: <604425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604425#issuecomment-7878880988
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some things that would make kernel.nix smaller, mostly on the upstream side:
> ...

I'll investigate these on the upstream side but for now I think the package is good as is.

>  kernel.debug

This is how the upstream works and it's fetched on-demand from Hydra. I think it's OK to keep it as is.

> 7.2 is EOL. Is there a plan to move to 6.18 LTS, so src can come from linux_6_18.src?

Upstream issue and maybe later.

> Is the source overlay in postFixup needed here, or is plain separateDebugInfo enough?

it is needed since the hook picks overlay files at unpack only
