From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openvswitch : upgrade 2.5.4 -> 2.9.2 and vlans
Date: Tue, 27 Feb 2018 08:22:37 +0000
Message-ID: <35127.c368783868@nixpkgs.nixlore.dev>
In-Reply-To: <35127@nixpkgs.nixlore.dev>
References: <35127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35127#issuecomment-368783868
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed an implementation in the `network-interfaces-systemd.nix` which means that `networking.vswitches` can now be used with `networking.useNetworkd=true` :)

I found that using systemd is much, much, much more stable than scripted interfaces. Internal interfaces (created by openvswitch) can be referred to and configured in the normal `networking.interfaces`. The only thing that could need fixing (improved, really), is to add a warning if the user tries to configure a IP address and a physical (i.e. **not** internal) interface : this actually works, but the address will be unusable.

Also, I fixed an mistake in the stop process of the switch (that was not cleaning the switch correctly)
