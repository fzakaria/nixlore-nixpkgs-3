From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: use tmpfiles to setup state directories
Date: Fri, 18 Oct 2019 10:14:13 +0000
Message-ID: <71322.c543652961@nixpkgs.nixlore.dev>
In-Reply-To: <71322@nixpkgs.nixlore.dev>
References: <71322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71322#issuecomment-543652961
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Note: I didn't update `nm-setup-hostsdirs`, which creates directories in `/run/NetworkManager/hostsdirs/`, each of these allowing a configured user to drop in `host` files, and reconfigures the NM-provided dnsmasq to watch these directories.~

~It seems to be a purely nixos-specific feature introduced in https://github.com/NixOS/nixpkgs/pull/41715 - I couldn't the PR to master.~

~While I find such a feature by itself pretty scary and would rather not see it in nixpkgs (we have `networking.extraHosts` and `nss` for that) - according to systemd's terminilogy, `/run/NetworkManager` would be considered a `RuntimeDirectory`, subject to cleanup on each restart of `NetworkManager` - so it's probably not the right location for "local overrides" anyways. @rickynils, what are your thoughts?~

I opened up https://github.com/NixOS/nixpkgs/pull/71337 to discuss `networking.networkmanager.dynamicHosts`.
