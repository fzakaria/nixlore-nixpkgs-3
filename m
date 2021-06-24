From: "tv42" <tv42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switch to systemd-networkd
Date: Thu, 24 Jun 2021 22:04:31 +0000
Message-ID: <10001.c867983428@nixpkgs.nixlore.dev>
In-Reply-To: <10001@nixpkgs.nixlore.dev>
References: <10001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10001#issuecomment-867983428
X-GitHub-Login: tv42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, I've been using systemd-networkd exclusively with nixos-20.09 and nixos-21.05, to great success.

```
    networking.dhcpcd.enable = false;
    networking.useNetworkd = true;
    networking.useDHCP = false;

    # this keeps failing, both the binary and the finality of such state
    # is a fallacy anyway
    systemd.services."systemd-networkd-wait-online".enable = false;
```
