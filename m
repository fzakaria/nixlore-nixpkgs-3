From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flexget: Could not find a version that satisfies the requirement zxcvbn-python (from FlexGet==2.20.22) (from versions: )
Date: Thu, 30 May 2019 05:26:05 +0000
Message-ID: <62110.c497207568@nixpkgs.nixlore.dev>
In-Reply-To: <62110@nixpkgs.nixlore.dev>
References: <62110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62110#issuecomment-497207568
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sjau r-ryantm is my bot. Anyway, it looks like it successfully built it in https://github.com/NixOS/nixpkgs/pull/60526

It looks like it was merged on May 1st, and continued to build on Hydra after May 1st: https://hydra.nixos.org/job/nixpkgs/trunk/flexget.x86_64-linux

Probably some dependency change messed it up. You could do some kind of binary bisection to figure out what commit broke it, or try to track down the error message, maybe zxcvbn-python is what broke it?

cc @FRidh because it's python related.
