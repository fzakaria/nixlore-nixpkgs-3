From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add nix.optimise service
Date: Thu, 22 Sep 2016 03:23:06 +0000
Message-ID: <18378.c248801083@nixpkgs.nixlore.dev>
In-Reply-To: <18378@nixpkgs.nixlore.dev>
References: <18378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18378#issuecomment-248801083
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

72d9919 uses `serviceConfig.ExecStart` without `.out` and makes `startAt` a list.

I left the config setting as `automatic` rather than `enable` b/c I think @joachifm has it right.

I looked at the way that `/etc/nix/nix.conf` is produced by `nixos/modules/services/misc/nix-daemon.nix`, and it doesn't look like it has support for `auto-optimise-store` at all.  So I'm leaving that to be tackled separately.

Sorry for the long turn-around time ... thanks for the patience.
