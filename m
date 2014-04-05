From: "chexxor" <chexxor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager package: Error launching. "Missing or misconfigured D-Bus session bus daemon"
Date: Sat, 05 Apr 2014 22:06:27 +0000
Message-ID: <1119.c39652178@nixpkgs.nixlore.dev>
In-Reply-To: <1119@nixpkgs.nixlore.dev>
References: <1119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1119#issuecomment-39652178
X-GitHub-Login: chexxor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to start virt-manager with my user, which is non-root, after adding these to my `configuration.nix` file, rebuilding, and rebooting.

```
    users.extraUsers.vagrant = {
        extraGroups = [ "libvirtd" ];
    };
    virtualisation.libvirtd.enable = true;
```
