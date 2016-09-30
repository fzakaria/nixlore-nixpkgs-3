From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: logToJournal breaks when journald is stopped and started
Date: Fri, 30 Sep 2016 14:09:09 +0000
Message-ID: <16096.c250753790@nixpkgs.nixlore.dev>
In-Reply-To: <16096@nixpkgs.nixlore.dev>
References: <16096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16096#issuecomment-250753790
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I think I found the source of a problem, but I need some advice. See these lines: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/activation/switch-to-configuration.pl#L216
- Do we need to restart sockets at all? I thought that they would be "restarted" automatically when the service is restarted;
- We add a service to stop and start lists instead of a socket in line 227. I think that's a bug;
- Even if we do need to restart sockets, we don't want to do this when `X-StopIfChanged` is disabled. Therefore we probably want to move socket restarting logic under `else` (line 242).
