From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Enables /etc/rc.local compatibility via systemd
Date: Sun, 18 Jan 2015 14:54:38 +0000
Message-ID: <5825.c70411055@nixpkgs.nixlore.dev>
In-Reply-To: <5825@nixpkgs.nixlore.dev>
References: <5825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5825#issuecomment-70411055
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AFAIK, there is no way to run it synchronously with systemd (but I'm no expert). I think the only way is to specify dependencies to achieve the needed execution order (constraints). That's why I'm wondering if this PR is a good idea... My thinking is that this rc.local option is too generic for the asynchronous world of systemd.
> 
> The option that @7c6f434c mentioned, boot.postBootCommands, is said to run before systemd is started. (And I would presume it runs synchronously...) Does that option meet your requirements?

Having an option to run something late enough asynchronously and an
option to run something before systemd synchronously is a good idea; 
but the difference would have to be described somewhere.

> (Ok, I didn't know "exit 0" was a common thing in rc.local.)
