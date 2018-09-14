From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: patch `_setxkbmap` completion script
Date: Fri, 14 Sep 2018 15:15:48 +0000
Message-ID: <46152.c421391352@nixpkgs.nixlore.dev>
In-Reply-To: <46152@nixpkgs.nixlore.dev>
References: <46152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46152#issuecomment-421391352
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer another idea I just had is to write a `symlinkJoin`wrapper for `zsh` which is activated when `services.xserver` and `programs.zsh` is enabled. In the end we need some (more-or-less) heuristic approach if we want to conditionally fix `setxkbmap` completions.

I'm absolutely not sure about this, it's possibly the easiest alternative to simply `/run/current-system` to get this working for NixOS users at least.
