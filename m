From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Re-enable some SysRq-s disabled by pulling in systemd defaults
Date: Sun, 29 Mar 2020 19:20:37 +0000
Message-ID: <83694.c605685952@nixpkgs.nixlore.dev>
In-Reply-To: <83694@nixpkgs.nixlore.dev>
References: <83694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83694#issuecomment-605685952
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ubuntu sets its defaults to `176`, which disables `0x2` and `0x4`, as well as the nicing of all RT tasks.
> I had to look up the shortcut for `256` (it's `n`), not sure if we want that. (I'm thinking about some industrial applications with hard rt requirements, and a keyboard standing around)
> 
> What do you think about `176`?

Without `0x4` you won't be able to get the keyboard back from i.e. the XServer, so sysrq wouldn't help much if the XServer hangs.
