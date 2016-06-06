From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Set KillUserProcesses=no in logind.conf
Date: Mon, 06 Jun 2016 12:07:57 +0000
Message-ID: <16021.c223940659@nixpkgs.nixlore.dev>
In-Reply-To: <16021@nixpkgs.nixlore.dev>
References: <16021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16021#issuecomment-223940659
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the default should be `KillUserProcesses=no` until at least tmux / screen work again with `KillUserProcesses=yes` (maybe the solution will be a systemd unit) .
If users still have custom software that needs to be preserved throughout sessions, they can start it inside a screen / tmux like it is a common practice today.

I tried `KillUserProcesses=no` inside `services.logind.extraConfig` but somehow my tmux sessions are still being killed after I logout. Can anyone confirm that this works with the current master?
