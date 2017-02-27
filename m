From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-container tool is broken if $NIXOS_CONFIG environment variable is set
Date: Mon, 27 Feb 2017 17:49:27 +0000
Message-ID: <22948.c282795460@nixpkgs.nixlore.dev>
In-Reply-To: <22948@nixpkgs.nixlore.dev>
References: <22948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22948#issuecomment-282795460
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz, yes, latitude is the name of host system. I don't think that the host's config *should* be used inside of the container. I created an empty container by running `nixos-container create foo`, which gets me the error message I cited above. Then I tried creating a container with a running ssh daemon, `nixos-container create foo --config 'services.openssh.enable = true; users.extraUsers.root.openssh.authorizedKeys.keys = ["ssh-rsa AAAA..."];'`, but this behaves exactly the same way. I can re-produce this issue reliably on two different machines, both of which run a very recent NixOS `master`, i.e. revision a9584c9 from today.
