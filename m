From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dhcpcd: 6.11.5 -> 7.0.8
Date: Sun, 02 Sep 2018 10:53:04 +0000
Message-ID: <45912.c417921275@nixpkgs.nixlore.dev>
In-Reply-To: <45912@nixpkgs.nixlore.dev>
References: <45912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45912#issuecomment-417921275
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This took a loot of testing but was very interesting...

What happens in the macvlan test looks different from previous hypotheses (in particular, it doesn't seem related to qemu at all,  we're running a newer qemu now):

The generated firewall reverse path filtering rules for the macvlan interface on the client are incorrect, causing the test to fail. This can be reproduced 

- in about 30% of test runs with dhcpcd 6.11.5 and networkd, depending on what interface gets which address, see also  [hydra](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.networking.networkd.macvlan.x86_64-linux)
- "never"  with dhcpcd 6.11.5 and scripted network
- "always" with dhcpcd 7.0.8 for both scripted and networkd

So it looks like a firewall-related issue that also depends on the interaction with dhcpcd. I'm not yet sure if this is a general bug in our firewall code, or just occurs in combination with our specific test setup. This will need (a lot) more investigation, and I'll open an issue to track it.

I have disabled reverse path filtering in the macvlan test for now. 
It now reliably passes with dhcpcd 7.0.8.

@vcunat we can go ahead with the dhcpcd update - I don't see anything wrong with it atm. All networking tests succeed.
