From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd timers can result in changed services not being restarted reliably
Date: Thu, 01 Nov 2018 14:20:39 +0000
Message-ID: <49415.c435055275@nixpkgs.nixlore.dev>
In-Reply-To: <49415@nixpkgs.nixlore.dev>
References: <49415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49415#issuecomment-435055275
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related:

The NixOS consul systemd service sets `TimeoutStartSec = "0";`, which is likely wrong (at least neither me nor `boucman` from IRC `#systemd` can guess what that's for).

I asked about that on https://github.com/NixOS/nixpkgs/commit/9ce0c1cb7113#r23138805 but never got an answer from @wkennington.
