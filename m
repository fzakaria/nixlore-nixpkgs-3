From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: use pkgsi686Linux for pkgs_i686
Date: Wed, 26 Apr 2017 06:59:50 +0000
Message-ID: <24772.c297258265@nixpkgs.nixlore.dev>
In-Reply-To: <24772@nixpkgs.nixlore.dev>
References: <24772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24772#issuecomment-297258265
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Deprecation traces always had the problem with inability to differentiate between `nix-env -qa` and direct reference.  There's still no way around that AFAIK; `nix-env` would probably have to get modified.

I think in this state it can go without an entry in release notes, as `pkgs_i686` is only used on a few places and even there it would mean a change only in rather special circumstances (i.e. when you hit this bug).
