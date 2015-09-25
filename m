From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS installer (14.12): reconfiguration requires network due to (sic!) manual rebuild
Date: Fri, 25 Sep 2015 14:17:44 +0000
Message-ID: <10036.c143235844@nixpkgs.nixlore.dev>
In-Reply-To: <10036@nixpkgs.nixlore.dev>
References: <10036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10036#issuecomment-143235844
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nkaretnikov: You asked about how to blacklist a package but not specifically `dhcpcd`.

If you want to disable DHCP (and thus `dhcpcd`) it's better to use `networking.useDHCP = false` or even `systemd.services.dhcpcd.enable = false` instead of replacing the package by `null` (which is going to end up with a failure to start the `dhcpcd.service`).
