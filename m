From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NIX_SSHOPTS not passed properly to nix-build in nixos-rebuild.sh
Date: Mon, 17 Feb 2020 10:04:17 +0000
Message-ID: <80142.c586912609@nixpkgs.nixlore.dev>
In-Reply-To: <80142@nixpkgs.nixlore.dev>
References: <80142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80142#issuecomment-586912609
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok. I've debugged the issue and figure out that NIX_SSHOPTS passes fine up to inner `nix-build`. There may be issues when you use remote nixos operations, but for stock `switch` it passes fine.

Can you try
```
nix-build '<nixpkgs/nixos>' -A system \
  --option extra-binary-caches ssh://nix-ssh@server \
  --option builders ssh://nix-ssh@server \
  -j 0
```
with your NIX_SSHOPTS hook?

For me, NIX_SSHOPTS doesn't work at all. What works, is setting ssh host in `/etc/ssh/ssh_config`:
```
Host remote_host
  IdentityFile /root/.ssh/private.key
  User your_user
```
