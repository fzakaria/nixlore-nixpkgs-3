From: "ryantrinkle" <ryantrinkle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nat: add extraCommands option
Date: Sun, 03 Dec 2017 16:19:08 +0000
Message-ID: <32258.c348790760@nixpkgs.nixlore.dev>
In-Reply-To: <32258@nixpkgs.nixlore.dev>
References: <32258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32258#issuecomment-348790760
X-GitHub-Login: ryantrinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth `extraStopCommands` makes sense to me - I'll add that.  I don't think `mkBefore` and `mkAfter` are quite powerful enough to do what we would need here: `networking.nat` uses `networking.firewall.extraCommands` to insert *itself* into the firewall code, but we need our commands to run in the middle of those inserted nat commands, not before or after the nat commands.
