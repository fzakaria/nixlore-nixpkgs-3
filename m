From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: Put config builder into pkgs
Date: Thu, 02 Aug 2018 13:41:06 +0000
Message-ID: <44322.rc207229281@nixpkgs.nixlore.dev>
In-Reply-To: <44322.rc207035799@nixpkgs.nixlore.dev>
References: <44322@nixpkgs.nixlore.dev> <44322.rc207035799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44322#discussion_r207229281
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/config.nix b/pkgs/tools/package-management/nix/config.nix
> @@ -0,0 +1,69 @@
> +{ runtimeShell, writeReferencesToFile, runCommand
> +, nix, lib
> +}:
> +
> +{ cfg }:

For non-NixOS users it's nicest to have the options here, along with defaults. At the same time, we shouldn't duplicate work. However, because this derivation would fail to build if certain attributes in `cfg` are missing, I am of the opinion they should be added directly as parameters of this function, and thus `cfg` be dropped.

Frankly, I don't mind so much how it looks. Either way works for me.
