From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: security.lockKernelModules hides(?) /boot device
Date: Fri, 29 Sep 2017 17:54:53 +0000
Message-ID: <29019.c333194916@nixpkgs.nixlore.dev>
In-Reply-To: <29019@nixpkgs.nixlore.dev>
References: <29019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29019#issuecomment-333194916
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you switch into the configuration from a non-locked state or boot into a new configuration with that option enabled? If the latter it should work because you should have all the required modules loaded but in the former case it might not work, depending on whether you had the requisite modules already loaded.

Switching into a configuration with this option enabled without also having already loaded all requisite kernel modules will break anything that depends on those kernel modules until reboot. Worst case scenario is you need to boot into an older generation.

I recommend testing in a vm before booting into the configuration and certainly never switch into it without being certain that you have all kernel modules you need already loaded (and that they won't be unloaded for some reason during switching).
