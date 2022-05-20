From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build fails with 8GB space on /tmp - No space left on device
Date: Fri, 20 May 2022 16:34:01 +0000
Message-ID: <54707.c1133103357@nixpkgs.nixlore.dev>
In-Reply-To: <54707@nixpkgs.nixlore.dev>
References: <54707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54707#issuecomment-1133103357
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ensuring that `/nix/store` shares a filesystem with builds may be helpful for making things like reflink and `copy_file_range` work for speeding up certain builds a bit. It feels reasonable to keep Nix contained to `/nix`, anyhow.

In my specific case, `/nix` is its own ZFS dataset. [@grahamc does likewise](https://grahamc.com/blog/nixos-on-zfs), which is likely to serve as inspiration for others. ZFS doesn't _currently_ implement any significant optimisations for same-dataset copies, but those are being actively worked on.
