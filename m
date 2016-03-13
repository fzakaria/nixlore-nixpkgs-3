From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to properly setup a shared (home) printer?
Date: Sun, 13 Mar 2016 20:19:32 +0000
Message-ID: <13901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13901
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info
- Kernel: Linux ... 4.4.4 #1-NixOS SMP Thu Mar 3 23:10:04 UTC 2016 x86_64 GNU/Linux
- System: 16.09pre78286.0bf8a1a (Emu)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre78286.0bf8a1a"
## Describe your issue here

I'm unable to set up a working shared printer on a NixOS server by following existing docs.

What I'd like to have is a shared home printer, which would allow anyone within the same LAN to print.

Related parts of my configuration.nix looks like:

```
    services.printing.enable = true;
    services.printing.gutenprint = true;
    services.printing.browsing = true;
    services.printing.defaultShared = true;

    avahi.enable = true;
    avahi.publish.enable = true;
    avahi.publish.domain = true;
    avahi.publish.userServices = true;

    services.firewall.enable = true;
    services.firewall.allowedTCPPorts = [ 631 ];
    services.firewall.allowedUDPPorts = [ 631 ];
    services.firewall.extraCommands = ''
        iptables -I INPUT -p udp --dport mdns -d 224.0.0.251 -j ACCEPT   # zeroconf
        iptables -I OUTPUT -p udp --dport mdns -d 224.0.0.251 -j ACCEPT  # zeroconf
    '';
```

I can add a printer through CUPS web UI, enable CUPS printer sharing from there, and see and add the printer on OSX client (as a bonjour printer). But printing from OSX fails. Journal shows the following error from CUPS:

```
Unable to encrypt connection: Unable to create server credentials.
```

Only Google results for that message are from cups code, so this sounds like a rare issue.

I tried to customize cupsd.conf to allow printing without authentication, but without any success.

A bonus would be to make the printer work as "AirPrint-printer" on iOS devices. I've managed to created AirPrint...service -file using https://github.com/tjfontaine/airprint-generate and get that loaded by avahi (by adding it ${avahi}/etc/avahi/services in a custom avahi.postInstall), but it still didn't work event without firewall disabled.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13901
