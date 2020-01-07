From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: 14.2.4 -> 14.2.5
Date: Tue, 07 Jan 2020 07:01:35 +0000
Message-ID: <77167.c571462791@nixpkgs.nixlore.dev>
In-Reply-To: <77167@nixpkgs.nixlore.dev>
References: <77167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77167#issuecomment-571462791
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ready for review. I'll hopefully be able to deploy this to a test cluster soonish, but I think it's good from testing in VMs.

There's a critical bug in the current 14.2.4 version which may cause OSD corruption when bluestore WALs are on separate devices.
There are other, smaller changes to deps and behaviour (specifically more health checks) that required tests to be tuned slightly.

Note that the multi node test currently fails because of a regression in the python test suite which causes files to no longer be shared among VMs in `/tmp/shared`. Reverting ef5bc381f969205493897b121ce36ecd7bdc1974 causes the ceph test to succeed, so I think we're good from this side.
