From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LightDM doesn't get global NixOS environment
Date: Tue, 10 Sep 2019 03:14:55 +0000
Message-ID: <68383.c529750713@nixpkgs.nixlore.dev>
In-Reply-To: <68383@nixpkgs.nixlore.dev>
References: <68383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68383#issuecomment-529750713
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, we'd basically have to make an identical call to `environment.profileRelativeSessionVariables` wherever `environment.profileRelativeEnvVars` is used.

We could drop things like
https://github.com/NixOS/nixpkgs/blob/a10ba70aa22fef699d075f6704b850764b1e8208/nixos/modules/services/x11/display-managers/gdm.nix#L146
and wrapping the greeters in that way, because it just looks pretty unpleasant :smile: .
