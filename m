From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `boot.crashDump.enable = true` severely overheats CPU
Date: Sun, 11 Aug 2019 07:55:44 +0000
Message-ID: <66464.c520208313@nixpkgs.nixlore.dev>
In-Reply-To: <66464@nixpkgs.nixlore.dev>
References: <66464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66464#issuecomment-520208313
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `"idle=poll"` parameter passed in the module (`nixos/modules/misc/crashdump.nix`) sounds like it might stress the CPU (on a quick glance).

I've also experienced this. `"idle=poll"` [documentation][] says:

```
	idle=		[X86]
			Format: idle=poll, idle=halt, idle=nomwait
			Poll forces a polling idle loop that can slightly
			improve the performance of waking up a idle CPU, but
			will use a lot of power and make the system run hot.
			Not recommended.
			idle=halt: Halt is forced to be used for CPU idle.
			In such case C2/C3 won't be used again.
			idle=nomwait: Disable mwait for CPU C-states
```

[documentation]: https://www.kernel.org/doc/Documentation/admin-guide/kernel-parameters.txt

> Quick question: how can I tell `nixos-rebuild` to use a local nixpkgs repo?

```nixos-rebuild -I nixpkgs=./path/to/nixpkgs ...```
