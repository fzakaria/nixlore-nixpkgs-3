From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error when using resolvectl
Date: Sat, 16 Feb 2019 05:56:53 +0000
Message-ID: <55765.c464297661@nixpkgs.nixlore.dev>
In-Reply-To: <55765@nixpkgs.nixlore.dev>
References: <55765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55765#issuecomment-464297661
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think your resolved is not running and I exspect that following command tells that the unit is not found:
`
sudo systemctl status systemd-resolved
`

If so, the you should set following NixOS option in case you using networkmanager
`
networking.networkmanager.dns = "systemd-resolved";
`
or if not then following option
`
services.resolved.enable = true
`
