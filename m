From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fuse: init
Date: Mon, 12 Aug 2019 04:22:16 +0000
Message-ID: <66480.c520295300@nixpkgs.nixlore.dev>
In-Reply-To: <66480@nixpkgs.nixlore.dev>
References: <66480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66480#issuecomment-520295300
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we need an enable option?
> Should I move all fuse related logic into this module?

I would say "yes" to both:
- `programs.fuse` name makes much more sense then
- pulling all pieces together makes the module easier to understand

The module is fine to merge as is, though.

Looking through `profiles/base.nix` and `security/wrappers` I am not sure why `profiles/base.nix` puts fuse into `systemPackages`—security wrappers look like fuse and fuse3 binaries are _always_ installed.
