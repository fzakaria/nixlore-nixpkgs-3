From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Use stdenvNoCC to build
Date: Tue, 26 Sep 2017 18:56:37 +0000
Message-ID: <29617.rc141151462@nixpkgs.nixlore.dev>
In-Reply-To: <29617.patch.d349f9a34006@nixpkgs.nixlore.dev>
References: <29617@nixpkgs.nixlore.dev> <29617.patch.d349f9a34006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29617#discussion_r141151462
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/nix/default.nix b/pkgs/stdenv/nix/default.nix
> @@ -1,15 +1,13 @@
>  { lib
> -, crossSystem, config
> +, crossSystem, config, overlays

Hmm, this was missing since 92edcb7ebbf5 and noone has encountered/reported the error, I guess, as we currently only use this file for "x86_64-solaris".
