From: "nuxeh" <nuxeh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: pi-hole
Date: Sun, 01 Nov 2020 16:19:32 +0000
Message-ID: <61617.c720113138@nixpkgs.nixlore.dev>
In-Reply-To: <61617@nixpkgs.nixlore.dev>
References: <61617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61617#issuecomment-720113138
X-GitHub-Login: nuxeh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @JamieMagee, apologies, I've had some difficulty getting a chance to look a this again, but here is a branch for the original work I did on it.

https://github.com/nuxeh/nixpkgs/tree/add-pi-hole

I was planning to upgrade all the packages, but they changed the `pihole-FTL` to using CMake recently, so that turned out to be a non-trivial change, and since I did a certain amount of testing with the 5.0 I thought it could be better to share it with that "working" version.

Here is a `vm.nix` for testing with [nixos-shell](https://github.com/Mic92/nixos-shell):

```nix
{ config, pkgs, ... }:

{
  boot.kernelPackages = pkgs.linuxPackages_latest;
  services.openssh.enable = true;

  virtualisation.qemu.networkingOptions = [
    "-net nic,netdev=user.0,model=virtio"
    "-netdev user,id=user.0,hostfwd=tcp::8888-:80"
  ];

  services.pihole = {
    enable = true;
    interface = "eth0";
    webInterface = true;
  };

  networking.firewall.enable = false;
}
```

Which can be run with the following from a checked out nixpkgs tree:

```
NIX_PATH=nixpkgs=. nixos-shell
```

From there, you can access the port-forwarded web UI at [http://localhost:8888/pihole/](http://localhost:8888/pihole/).

Generally regarding my original progress on this, I got the `pihole-FTL` service to build and run, and the web interface hosted with `lighttpd`, but after that point, since I haven't actually used pihole before, I wasn't very sure what a "working" install would look like, so I lost some momentum.

The pihole core is a bunch of bash scripts with hard-coded paths, I took a naive approach of attempting to patch all those paths, but somehow feel that there might be a better way to get it working.

Hope this helps!
