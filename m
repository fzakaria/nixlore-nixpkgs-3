From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-nspawn: reload or restart machines on config change
Date: Tue, 07 Apr 2020 14:24:09 +0000
Message-ID: <84608.c610417166@nixpkgs.nixlore.dev>
In-Reply-To: <84608@nixpkgs.nixlore.dev>
References: <84608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84608#issuecomment-610417166
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One problem with that I see now is that change of one nspawn container will trigger restart

Can you explain why? This doesn't restart everything from `systemd-nspawn@.service`, right?

> Using systemd.services.<name>.restartTriggers = environment.etc."systemd/nspawn".source ?

But that wouldn't cover the reload, right?

> This is blocked on the systemd bump, which is blocked on some of the tests failing currently (more context in #nixos-systemd)

That's fine, I'll change it accordingly as soon as the bump is out. I don't expect this to get merged too soon, I mainly wanted to get some feedback for now :)
