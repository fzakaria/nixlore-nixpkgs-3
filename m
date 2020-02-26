From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs-unstable release channel 2-4 days out-of-sync from hydra
Date: Wed, 26 Feb 2020 02:45:33 +0000
Message-ID: <81081.c591209475@nixpkgs.nixlore.dev>
In-Reply-To: <81081@nixpkgs.nixlore.dev>
References: <81081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81081#issuecomment-591209475
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While researching for this issue, I noticed that trunk on hydra was held up by `chromium.aarch64` https://hydra.nixos.org/eval/1572374 , specifically https://hydra.nixos.org/build/113412855

I think it might be worth while to have a discussion about packages which take obscene amounts of time to compile (most likely to be aarch64 jobs). The https://hydra.nixos.org/build/113412855 job is currently referenced in 15 evaluations, which means that it's been roughly 60 hours since it was first evaluated.
