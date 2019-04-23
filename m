From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardened: option to use hardened-malloc systemwide
Date: Tue, 23 Apr 2019 21:53:55 +0000
Message-ID: <59955.c485989098@nixpkgs.nixlore.dev>
In-Reply-To: <59955@nixpkgs.nixlore.dev>
References: <59955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59955#issuecomment-485989098
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That looks great - there's of course this slight ... incongruity ... with the traditional way things work in nix-land - to minimize runtime link resolution. But these mallocs don't universally support linking directly into a libc and it's not practical to `wrapProgram` every binary in the system, so I can't think of anything better than a global `LD_PRELOAD`.
