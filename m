From: "gcerar" <gcerar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding mount options for swap
Date: Thu, 29 Oct 2015 22:35:55 +0000
Message-ID: <6603.c152346994@nixpkgs.nixlore.dev>
In-Reply-To: <6603@nixpkgs.nixlore.dev>
References: <6603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6603#issuecomment-152346994
X-GitHub-Login: gcerar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for long pause. After some research, setting discard on swap is NOT good idea. (see [source](https://www.linuxquestions.org/questions/linux-hardware-18/should-trim-be-used-on-swap-partition-901701/)). Setting it, would trigger trim command every time block clears, which leads to poor performance when swap is under pressure.

Issue can be closed.
