From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `networking.domain` is ignored
Date: Tue, 12 May 2020 13:44:32 +0000
Message-ID: <87633.c627355149@nixpkgs.nixlore.dev>
In-Reply-To: <87633@nixpkgs.nixlore.dev>
References: <87633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87633#issuecomment-627355149
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the implementation:

```nix
{
  # ...

  config = {
    # ...

    # Set the host and domain names in the activation script.  Don't
    # clear it if it's not configured in the NixOS configuration,
    # since it may have been set by dhcpcd in the meantime.
    system.activationScripts.hostname =
      optionalString (cfg.hostName != "") ''
        hostname "${cfg.hostName}"
      '';
    system.activationScripts.domain =
      optionalString (cfg.domain != null) ''
        domainname "${cfg.domain}"
      '';
  };

  # ...
}
```

It would be useful to know what network manager you're using (dhcpcd, connman, networkd, NetworkManager, etc.), how your network interfaces are configured, and whether `/etc/resolv.conf` contains a `domain ...` line.
