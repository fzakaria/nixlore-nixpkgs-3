From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/i2c: add displays.enable option, use it in dux-shell and ddccontrol
Date: Thu, 31 Dec 2026 13:30:22 +0000
Message-ID: <608695.c8255330317@nixpkgs.nixlore.dev>
In-Reply-To: <608695@nixpkgs.nixlore.dev>
References: <608695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608695#issuecomment-8255330317
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The above design makes it a bit more ergonomic and makes the potential future addition of i2c scopes easier to be changed.

There are other modules with similar interfaces[^1], and `scopes` wouldn't merge well. We would have to default to `"all"` for compatibility, but that default is dropped once `ddccontrol` sets `[ "displays" ]`. A user with `hardware.i2c.enable = true` would then silently lose access to the other buses.

I updated the `displays.enable`'s description to say that it doesn't need `hardware.i2c.enable`.

[^1]: `hardware.coral`, `hardware.logitech`, `services.tdarr`
