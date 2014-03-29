From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add grsecurity module (RFC)
Date: Sat, 29 Mar 2014 04:24:53 +0000
Message-ID: <1875.c38986573@nixpkgs.nixlore.dev>
In-Reply-To: <1875@nixpkgs.nixlore.dev>
References: <1875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1875#issuecomment-38986573
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relaying some stuff I told Shea on IRC as answers to his questions:
1. I'd really like to hook this into the kernel configuration options and provide some means of having a 'minimal config'. My personal NixOps deployment has 70+ kernel modules that it disables - mostly things like lots of filesystems, and unused networking systems - that I deal with. It'd be nice to have a minimal kernel config that the grsec module could build on.
2. `3.2` and `3.13` are the only supported kernel versions, as they correspond to the grsecurity LTS/testing branches. Generally, stable follows the ubuntu LTS (so grsecurity stable will soon be 3.13 or possibly 3.14, after Trusty Tahir is released). Unstable follows the latest kernel, always - so it will become 3.14, 3.15, 3.16, etc..
   
   A related question: What about grsecurity updates on the NixOS stable branch? IMO, they should certainly go in, but the kernel release cycle vs the NixOS stable release cycle probably doesn't match, so testing will likely be out of date a lot, or we'll need to promote newer kernels to the stable branch so 'testing' grsecurity deployments don't break.
   
   Note that 'testing' just implies a newer kernel and possibly newer features/protections - I generally find it quite stable, but it DOES always track upstream closely.
3. Some thought needs to go into declarative `gradm` policies - for those who aren't aware, `gradm` works in a 'learning mode' where you let it watch your system and build a set of logs. This happens while your system is in production. Eventually, you compile the logs to a policy and enable it in the kernel, enforcing it.
   
   I'm not sure how to manage this off hand. It would be excellent if a service could automatically carry a policy however - the `apparmor` module already allows something like this. Likewise, Shea mentions it'd be good to at least allow you to specify a policy file - you could enable learning mode in your test environment, and ship the compiled policy to your production environment.
