From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/knot: allow full configuration by nix values
Date: Mon, 17 Jul 2023 10:48:08 +0000
Message-ID: <81460.c1637872328@nixpkgs.nixlore.dev>
In-Reply-To: <81460@nixpkgs.nixlore.dev>
References: <81460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81460#issuecomment-1637872328
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, symlinking it sounds good to me.

> Actually I don't find it ideal to call the service "knot", but that's what we historically have in NixOS.

```
# apt policy knot
knot:
  Installed: 3.2.8-cznic.1~jammy
  Candidate: 3.2.8-cznic.1~jammy
  Version table:
 *** 3.2.8-cznic.1~jammy 500
        500 http://ppa.launchpad.net/cz.nic-labs/knot-dns-latest/ubuntu jammy/main amd64 Packages
        100 /var/lib/dpkg/status
     3.1.6-1ubuntu1 500
        500 http://de.archive.ubuntu.com/ubuntu jammy/universe amd64 Packages
# dpkg -S knot.service
knot: /lib/systemd/system/knot.service
```

That's also the reality in the upstream maintained apt packages.
