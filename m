From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restarting socket units
Date: Thu, 21 Nov 2019 11:29:35 +0000
Message-ID: <73853.c557044032@nixpkgs.nixlore.dev>
In-Reply-To: <73853@nixpkgs.nixlore.dev>
References: <73853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73853#issuecomment-557044032
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wouldn't this,in long running systems, let obsolete (and potentially vulnerable) daemon running even if the user is thinking that their system is updated?

I'm not sure I understand the question. Daemon (unit) would restart, only the socket wouldn't.
There won't be anything outdated. There's another issue restarting socket if it changes, but that's not in scope for this bug.

> Also,what software this is breaking exactly?

Any software that wants to have 100% uptime across changes.
