From: "ssgen" <ssgen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NetworkManager and dnsmasq binary
Date: Mon, 27 Apr 2015 23:54:16 +0000
Message-ID: <7593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7593
X-GitHub-Login: ssgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that I cannot share a connection through NetworkManager due to the following error:

start_sharing(): (enp0s10/enp0s10): failed to start dnsmasq: Could not find dnsmasq binary.

I have tried to make an overrideDerivation for pkgs.networkmanager, adding to configureFlags, after the original flags, the following one:

"--with-dnsmasq=${dnsmasq}/bin/dnsmasq"

but I still get the same message & result.

What can I do to make NetworkManager find the required binary ?

Thanks.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7593
