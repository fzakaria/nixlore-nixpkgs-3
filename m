From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Unix-tools: Cleanup and more tweaks
Date: Wed, 11 Apr 2018 17:52:18 +0000
Message-ID: <38712.rc180842798@nixpkgs.nixlore.dev>
In-Reply-To: <38712.rc180839386@nixpkgs.nixlore.dev>
References: <38712@nixpkgs.nixlore.dev> <38712.rc180839386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38712#discussion_r180842798
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/unix-tools.nix b/pkgs/top-level/unix-tools.nix
> @@ -44,6 +44,13 @@ in rec {
>    eject = singleBinary "eject" {
>      linux = pkgs.utillinux;
>    };
> +  getconf = singleBinary "getconf" {
> +    linux = pkgs.musl-getconf;
> +    darwin = pkgs.darwin.system_cmds;
> +  };
> +  getent = singleBinary "getconf" {

Okay, TYVM for the quick fix! I very much support the motivation/direction, thanks for pursuing it!
