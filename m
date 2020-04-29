From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zramSwap.enable doesn't work with nixos-rebuild build-vm
Date: Wed, 29 Apr 2020 19:46:03 +0000
Message-ID: <86061.c621424138@nixpkgs.nixlore.dev>
In-Reply-To: <86061@nixpkgs.nixlore.dev>
References: <86061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86061#issuecomment-621424138
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bandresen It helps with my real configuration, but not with the vm configuration.

Adding `swapDevices = [ ];` to the end of the vm configuration does not change the store path.

When I went to add it to my real configuration, I noticed I had a `mkForce` for `swapDevices`, as a hack to deal with bad behaviour by nixos-generate-config. (My configuration is in the discourse thread.) Simply commenting out my `swapDevices` attribute was enough to make zram be set up on boot. (For completeness, I also tried adding `swapDevices = [ ];` after commenting out my `mkForce` and I don't think the store path changed.)
