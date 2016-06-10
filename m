From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Rework grsecurity support
Date: Fri, 10 Jun 2016 12:21:37 +0000
Message-ID: <16107.c225167632@nixpkgs.nixlore.dev>
In-Reply-To: <16107@nixpkgs.nixlore.dev>
References: <16107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16107#issuecomment-225167632
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are there specific features you're concerned about related to the server deployment? The sysctl tuning or maybe the TCP simultaneous connect feature? It's not like the NixOS kernel _won't_ work in a server deployment. 

Keeping the old code would retain quite a bit of cruft (i.e.., all of the old grsecurity builder). The replacement would be a `linux-grsecurity` base kernel with `kernelPatches.grsecurity` and something like the following `extraKernelConfig`:

```
GRKERNSEC y
PAX y # not strictly required, should be selected automatically ...
GRKERNSEC_CONFIG_AUTO y
GRKERNSEC_CONFIG_SERVER y
GRKERNSEC_CONFIG_PRIORITY_SECURITY y
GRKERNSEC_SYSCTL n # not sure if this is strictly necessary, but just to be sure.
```

I don't see why something like that couldn't be added for headless server deployments. Then you could also do away with the usermode helper patch, that weakens vanilla grsecurity (as you've pointed out before). Note that the old grsec kernel also included other nixos-only stuff that further weakens the grsec protections vs vanilla, so this could be considered strictly better than what is currently available (for use in a non-NixOS environment).
