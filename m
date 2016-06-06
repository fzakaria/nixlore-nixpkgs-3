From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Set KillUserProcesses=no in logind.conf
Date: Mon, 06 Jun 2016 16:30:59 +0000
Message-ID: <16021.c224012473@nixpkgs.nixlore.dev>
In-Reply-To: <16021@nixpkgs.nixlore.dev>
References: <16021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16021#issuecomment-224012473
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem with singling out tmux / screen is that they aren't the only processes affected. At a first glance, we'd also need to fix:
- mosh
- nohup
- tightvnc
- [Every other VNC]
- And a host of other programs, many of which are effectively "done" and in practice going unmaintained.

Meanwhile, as was pointed out in the Debian thread, the _closer_ we get to a complete fix, the more frustrating it'll be for those users who find an exception.

Systemd's design makes sense from a blank-slate perspective, but we're not starting from a blank slate. It should be opt-in, not opt-out.
