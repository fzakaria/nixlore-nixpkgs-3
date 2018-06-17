From: "tenten8401" <tenten8401@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lutris: init at 0.4.18
Date: Sun, 17 Jun 2018 01:24:32 +0000
Message-ID: <42075.c397848299@nixpkgs.nixlore.dev>
In-Reply-To: <42075@nixpkgs.nixlore.dev>
References: <42075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42075#issuecomment-397848299
X-GitHub-Login: tenten8401
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like Lutris might need a re-work here to avoid using hardcoded folder names: https://github.com/lutris/lutris/blob/master/lutris/util/system.py#L314

It should probably be checking in $PATH instead of that.

I'll ask the dev team about it.

Edit: That was quick.
https://github.com/lutris/lutris/commit/403a83e18690511cb723f883254c86081870f050

It's going to need to be patched in manually for the time being I'm pretty sure.
