From: "wlhlm" <wlhlm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow access to /dev/net/tun inside containers
Date: Sat, 24 Sep 2016 21:35:45 +0000
Message-ID: <18822.c249388987@nixpkgs.nixlore.dev>
In-Reply-To: <18822@nixpkgs.nixlore.dev>
References: <18822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18822#issuecomment-249388987
X-GitHub-Login: wlhlm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if OpenVPN should implicitly give itself the necessary privileges (capability+device access) when it detects that it's inside a container.

Basically, what I was thinking was to merge this PR with the other one (#18823 - capabilities) to make things easier. Than I'd add options `containers.<name>.additionalCapabilities` for configuring capabilities and `containers.<name>.allowedDevices` for giving the container access to device files. Having these generic options would make things easier when adding things like FUSE access later down the road.

I would then add a third option `containers.<name>.enableTun` that would add `CAP_NET_ADMIN` and `/dev/net/tun` to the previously mentioned options. An `assertion` or `lib.warn` would be added to the openvpn module indicating to the admin that `containers.<name>.enableTun = true` is required when it detects that it runs inside a container. That way, the admin has to explicitly enable tunnel support in the container.

What do you think?
