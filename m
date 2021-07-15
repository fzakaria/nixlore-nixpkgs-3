From: "luizberti" <luizberti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Safe" auto-upgrades
Date: Thu, 15 Jul 2021 23:02:50 +0000
Message-ID: <34902.c881063584@nixpkgs.nixlore.dev>
In-Reply-To: <34902@nixpkgs.nixlore.dev>
References: <34902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34902#issuecomment-881063584
X-GitHub-Login: luizberti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this use case at a previous employer, and would like to pitch it to the discussion:

We had a large IoT fleet, with devices in all kinds of shoddy network conditions that we didn't control, and we need things to not only "auto-upgrade" as in "the OS", but any kind of upgrade runs the risk of severing the connection with the edge node, which would require sending out a field technician to manually flash the straggled device.

[Fedora IoT](https://getfedora.org/en/iot/) (based on Silverblue, which has a **very** similar value proposition to NixOS) offers this "healthcheck probes with automated rollback" functionality, through their own framework called [greenboot](https://github.com/fedora-iot/greenboot) which integrates with `systemd`.

This kind of functionality is absolutely a must for these cases where a botched update would straggle the node, and it would be amazing if NixOS had pervasive self-stabilizing functionality such as this.

Hopefully this helps elucidate the need for this feature, and inform the design of a solution

**Edit:** Other good references on this topic:
- [TUF: The Update Framework Specification](https://theupdateframework.github.io/specification/latest/)
- [Uptane](https://uptane.github.io/): Used to ship Over-the-Air updates to automobiles
- [How Android does OTA updates](https://source.android.com/devices/tech/ota)
