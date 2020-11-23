From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemctl kexec always boots /nix/var/nix/profiles/system even if custom profile is selected in nixos-rebuild
Date: Mon, 23 Nov 2020 09:45:45 +0000
Message-ID: <50300.c732046743@nixpkgs.nixlore.dev>
In-Reply-To: <50300@nixpkgs.nixlore.dev>
References: <50300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50300#issuecomment-732046743
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli I don't think that will fix the issue originally reported by @arianvp, which is that this doesn't work with profiles other than `system`, as in `nixos-rebuild boot -p my-profile`.

I might be remembering wrong, but systemd will iirc perform a kexec instead of a reboot if anything is loaded, which might also be an unpleasant surprise if switch-to-configuration did `kexec -l`, so I agree that this probably isn't a good idea.
