From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: DHCP in initrd
Date: Sun, 30 Jun 2019 08:37:52 +0000
Message-ID: <63941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63941
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm having issues to get dhcp address into the initrd and still have network manager work properly. The reason is I have a native root encrypted zfs notebook that I'd like to reboot remotely. So since the notebook is sometimes at home, sometimes at the office (with different subnets) I need to use dhcp in the initrd, otherwise I can't login remotely.


### Steps to reproduce

Add:

```networking.useDHCP```

to your configuration.nix and enable it. It will provide you with dynamic ip address in the initrd. However, useDHCP and `networking.networkmanager.enable = true;` don't mix so networkmanager has to be disabled. The problem with this approach is that once the system is fully booted (into KDE), there's no network manager available to easily turn on/off eth0, wifi0 etc......

Another option I tried is to add 

```boot.kernelParams = [ "ip=dhcp" ];```

to the configuration.nix. This works with some caveats: Suddenly my resolv.conf only had as single entry `options edns0` and wasn't able to resolve anything. I had to manually add nameserver x.x.x.x. A little solution was to use SystemD Resolved:

```
    services.resolved = {
        enable = true;
        fallbackDns = [ "10.0.0.1" "10.10.10.1" "10.100.100.1" "8.8.4.4" "8.8.8.8" ];
    };
```

That worked with some minor caveats. However the main problem with using `boot.kernelParams = [ "ip=dhcp" ];` was that I just stopped the initrd bootup process waiting to obtain an ip address.

So, how can I get simple dhcp obtained ip in the initrd while still being able to use network manager later on?

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63941
