From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactor nixos-install to separate out filesystem build logic
Date: Thu, 13 Apr 2017 12:16:13 +0000
Message-ID: <23026.c293877816@nixpkgs.nixlore.dev>
In-Reply-To: <23026@nixpkgs.nixlore.dev>
References: <23026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23026#issuecomment-293877816
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really, really don't want to complicate the installer with `fakechroot` stuff or a separate "prepare root" script.

Also, Nix 1.12 should enable us to simplify the installer quite a bit. We will be able to use `nix-build` with a store URI of `local?root=/mnt`, and `local` as a substituter to reuse paths from the installation CD. This will remove the need to copy a Nix closure to /mnt. In fact a lot of the /mnt initialisation can be omitted since it happens automatically.
