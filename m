From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable hasn't updated for 2 weeks
Date: Mon, 29 Oct 2018 10:43:49 +0000
Message-ID: <49384.c433864660@nixpkgs.nixlore.dev>
In-Reply-To: <49384@nixpkgs.nixlore.dev>
References: <49384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49384#issuecomment-433864660
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current failures seem strongly correlated with:

1) being "installer" tests (/rebooting internally)
2) timed out waiting for the VM to connect (300 sec timeout)
3) packet-epyc-1

They occur on release-18.09 as well, subjectively it looks like the same frequency of failures.

I also notice that error is occurring much, much more frequently after the new VM backdoor was added. I am not sure whether there *is* any correlation though, but maybe someone could proofread those changes.

I am unable to reproduce the failure locally unless I reduce the timeout to 5 seconds (from 300!)
The dmesg spam appears to suggest that the VMs tend to spend nowhere near as long (usually 30 seconds, still a factor of 10 off) starting up.

I personally don't feel that it's really a load/timeout issue, but the only idea I have for testing it out is to actually increase the timeout in `nixos/lib/test-driver/Machine.pm` to something obscene.
