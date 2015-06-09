From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] An importable modulesPath, once again
Date: Tue, 09 Jun 2015 12:36:43 +0000
Message-ID: <8204.c110342936@nixpkgs.nixlore.dev>
In-Reply-To: <8204@nixpkgs.nixlore.dev>
References: <8204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8204#issuecomment-110342936
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure I can, but:
1) it's a trap; no indication ahead of time or even after the fact that a
particular call to nix-build is going to need -I. The system will just
quietly do the wrong thing unless you notice
2) why make people jump through hoops for this, what is so bad about
keeping the old behavior that actually served a purpose?
3) the tests could be running in hydra. I don't get to specify -I there and
don't have guarantees about where it's pointing

On Tue, Jun 9, 2015 at 08:32 Nicolas B. Pierron notifications@github.com
wrote:

> Couldn't you use the -I command line argument? I am not sure I understand
> your problem with the <nixpkgs/…> notation.
>
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/8204#issuecomment-110340481.
