From: "jfrankenau" <jfrankenau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: add missing options
Date: Tue, 31 Jul 2018 16:34:33 +0000
Message-ID: <44233.c409285253@nixpkgs.nixlore.dev>
In-Reply-To: <44233@nixpkgs.nixlore.dev>
References: <44233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44233#issuecomment-409285253
X-GitHub-Login: jfrankenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I have been using the man pages and mostly been going through by hand and some XML queries on their sources using xq from the [yq](https://github.com/kislyuk/yq) package. Diffing would be the best way to go when thinking about updating it. I have actually used the man pages from systemd 239 which means that there are some options which are not yet supported but not the other way around I think. I hope that 239 comes to NixOS in the near future anyway.

Personally I have mixed feelings about replicating all those options in Nix. It is a tedious process and oftentimes not clear which NixOS option to use when looking at the systemd man pages, especially when systemd allows specifying an option more than once which needs to be abstracted into a list in Nix. Take for example `systemd.network.networks.<name>.address` and `systemd.network.networks.<name>.addresses`: One goes into [Network], the other contains [Address] sections and both are lists. I'd prefer on option tree which more closely resembles systemd units but that is difficult.
