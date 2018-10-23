From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: Introduce several tweaks to systemd-nspawn from upstream systemd
Date: Tue, 23 Oct 2018 07:42:22 +0000
Message-ID: <48771.c432132384@nixpkgs.nixlore.dev>
In-Reply-To: <48771@nixpkgs.nixlore.dev>
References: <48771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48771#issuecomment-432132384
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still don't get why the systemd package does not include multi-user.target.wants/machines.target

The ```wants``` from units are ignored. Try doing this:

```systemd.targets.machines.wantedBy = [ "multi-user.target" ];```

That should do the trick.
