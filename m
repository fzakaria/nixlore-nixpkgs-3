From: "Nekroze" <Nekroze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker service not starting with ZFS storage driver.
Date: Thu, 07 Jul 2016 05:33:38 +0000
Message-ID: <10492.c230983067@nixpkgs.nixlore.dev>
In-Reply-To: <10492@nixpkgs.nixlore.dev>
References: <10492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10492#issuecomment-230983067
X-GitHub-Login: Nekroze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I have had issues like this with ZFS mounts (although if its not for your root partition I recommend using the new zfs mounting method rather than managing it with nixos) and various other services. You just need to make sure the mount is there before the service starts.

For your setup you may need something like this added to your nixos configuration:

``` nix
systemd.services.docker.unitConfig.RequiresMountsFor = "/var/lib/docker";
```

Or it may need to reference the systemd mount service if the above does not work:

``` nix
systemd.services.docker.after = "var-lib-docker.mount";
```

I can confirm the second method works even for non-explicit (non nixos managed) zfs mounts that use the newer zfs mounting style. While the first should work, I have not tried it but its work a go as I think its intent is clearer.
