From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nobody` user shown in LightDM login screen
Date: Sun, 24 Jun 2018 23:52:54 +0000
Message-ID: <16557.c399799005@nixpkgs.nixlore.dev>
In-Reply-To: <16557@nixpkgs.nixlore.dev>
References: <16557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16557#issuecomment-399799005
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have failed to reproduce this issue on a system with the following `nix-info -m` output:
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.48, NixOS, 18.09pre143771.a8c71037e04 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

It appears that manually specifying `services.xserver.displayManager.hiddenUsers = ["nobody"]` is no longer necessary for LightDM not to list the `nobody` user.
