From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tmux server exits when display-manager.service restarts
Date: Thu, 22 Jun 2017 03:51:30 +0000
Message-ID: <26687.c310268211@nixpkgs.nixlore.dev>
In-Reply-To: <26687@nixpkgs.nixlore.dev>
References: <26687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26687#issuecomment-310268211
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I worked around this by (at @eternaleye's suggestion) running the tmux
server as a systemd user service, which causes the tmux server to
survive display-manager restarts *so long as* I stay logged in outside
the display manager, such as on a kernel console.
