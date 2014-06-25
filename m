From: "wavewave" <wavewave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: setup-hook.sh bug fix.
Date: Wed, 25 Jun 2014 13:23:59 +0000
Message-ID: <3053.c47099714@nixpkgs.nixlore.dev>
In-Reply-To: <3053@nixpkgs.nixlore.dev>
References: <3053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3053#issuecomment-47099714
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

inside nix-shell, $SHELL indicates bash /afs/
cern.ch/work/i/ikim/public/nix/store/6nh7yy3wk2bix057zaszi671jjl42p1p-bash-4.2-p45/bin/bash
maybe before finally getting into nix-shell, the nix-shell script picks up
/bin/bash? BTW, my /bin/bash on RHEL6 is 4.1.2.

On Wed, Jun 25, 2014 at 2:11 PM, Vladimír Čunát notifications@github.com
wrote:

> Hmm, the linux stdenv bootstraps its bash, so it should have the same
> version and configuration everywhere (even if you built all yourself).
> Maybe just nix-shell uses shell from PATH, I don't know that.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/3053#issuecomment-47092613.
