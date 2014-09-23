From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild / install-grub.pl broken in current master (may break upgrading between major NixOS releases)
Date: Tue, 23 Sep 2014 20:24:38 +0000
Message-ID: <4236.c56583799@nixpkgs.nixlore.dev>
In-Reply-To: <4236@nixpkgs.nixlore.dev>
References: <4236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4236#issuecomment-56583799
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following procedure fixed the issue for me:

 1) Determine the `system-<n>-link` profile that corresponds to `/run/booted-system`.
 2) Make that profile current by running `nix-env -p /nix/var/nix/profiles/system -G <n>`.
 3) Run `nix-collect-garbage -d`.

After these steps, the same `nixos-rebuild` that failed the last 30 times I called it suddenly succeeded. I rebooted the machine, and now it says happily:
```
# nixos-version 
14.10.git.4eedbfd (Caterpillar)
```
Go figure.
