From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] WIP: EDK2, OVMF.fd: fixes for cross-compilation + dependencies + armv7l
Date: Wed, 02 Jan 2019 03:49:14 +0000
Message-ID: <53064.rc244659523@nixpkgs.nixlore.dev>
In-Reply-To: <53064.rc244657673@nixpkgs.nixlore.dev>
References: <53064@nixpkgs.nixlore.dev> <53064.rc244657673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53064#discussion_r244659523
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/edk2/default.nix b/pkgs/development/compilers/edk2/default.nix
> @@ -1,16 +1,25 @@
> [...]
> -  "IA32"
> -else if stdenv.isx86_64 then
> -  "X64"
> -else if stdenv.isAarch64 then
> -  "AARCH64"
> -else
> -  throw "Unsupported architecture";
> +# Given a stdenv, returns the edk2-valid arch.

GitHub is being a bit of difficult here and bunches up the two previous comments together :/.

* * *

> Should still be a case on env.parsed.cpu.name.

Can you explain what you mean? Those strings ("IA32", "AARCH64") are the target names used by the edk2 build system.

* * *

> It's not a stdenv, it's a platform. probably should can it that not env too.

I'm not sure I understand the sentence. Though I think I got the gist of it. Is it that the comment is a bit misleading, where I'm misusing names that mean other things? I should have said "Given a platform(?) returns the edk2-valid arch."?
