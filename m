From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-sandbox: A generic sandboxing module
Date: Tue, 12 May 2020 14:07:45 +0000
Message-ID: <87661.r410079390@nixpkgs.nixlore.dev>
In-Reply-To: <87661@nixpkgs.nixlore.dev>
References: <87661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87661#pullrequestreview-410079390
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think this abstraction goes a bit too far. The options provided by systemd are already quite abstract and it is not quite clear what should go in each level. What if I have for example a python program that could run with all sandboxing options except the `MemoryDenyWriteExecute` one. I rather would prefer to have these options in every service set since they are quite service specific.
