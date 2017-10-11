From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualbox: Cannot load kernel modules
Date: Wed, 11 Oct 2017 14:42:39 +0000
Message-ID: <30316.c335834204@nixpkgs.nixlore.dev>
In-Reply-To: <30316@nixpkgs.nixlore.dev>
References: <30316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30316#issuecomment-335834204
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, this seems to make sense now:
We build the kernel, it generates a random seed.
Since we build the VirtualBox modules at a later time using the kernel source, the kernel source invokes the seed generation again and the seeds never line up.
I am going to turn `GCC_PLUGIN_RANDSTRUCT` off for now.
