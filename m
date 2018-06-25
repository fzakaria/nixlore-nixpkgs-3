From: "Mistuke" <Mistuke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC fails because argument list created by nix is too long
Date: Mon, 25 Jun 2018 17:24:22 +0000
Message-ID: <41340.c400030440@nixpkgs.nixlore.dev>
In-Reply-To: <41340@nixpkgs.nixlore.dev>
References: <41340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-400030440
X-GitHub-Login: Mistuke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 So I'm not sure it'll fix your particular problem.. It definitely adds the `-L` to a response file now. but it seems it also *still* expands them into `COLLECT_GCC_OPTIONS` which seems like a bug. 

But also more annoyingly, `collect2` doesn't seem to pass them on in an response file when it calls `ld`. So it seems like the fix is too superficial.
