From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: disable openFirewall by default
Date: Mon, 22 Mar 2021 17:53:28 +0000
Message-ID: <81490.c804270101@nixpkgs.nixlore.dev>
In-Reply-To: <81490@nixpkgs.nixlore.dev>
References: <81490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81490#issuecomment-804270101
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is dependent on use-case. If this change is made, then I will be unable to contact my machines magically when I upgrade my NixOS channels. It's pretty radical. People will have to learn about this implicit default, it will have to be included in the output of `nixos-generate-config` explicitly. The installer image ought to have `openFirewall = true;` on by default, for sure. Else, I'd have to do a `nixos-rebuild-switch` just to remotely install NixOS via `ssh`.

Currently, my procedure for installation from installer images on a Hetzner VPS or local physical server for me is:

1. Boot installer ISO
2. Change `nixos` user `passwd`
3. `ssh` into the machine remotely
4. `nixos-generate-config --root /mnt`
  (or whatever else I need to do in order to provision the machine)
5. `nixos-install`

After step 2, you could do anything with nixops, deploy-rs, etc. It's quite handy.

The proposed change would make me unable to do this, correct? Effectively disabling `ssh` by default just messes with provisioning.
