From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Unix-tools: Cleanup and more tweaks
Date: Wed, 11 Apr 2018 17:49:35 +0000
Message-ID: <38712.rc180842001@nixpkgs.nixlore.dev>
In-Reply-To: <38712.rc180839386@nixpkgs.nixlore.dev>
References: <38712@nixpkgs.nixlore.dev> <38712.rc180839386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38712#discussion_r180842001
X-GitHub-Login: matthewbauer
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

Okay addressed in 27dd87222769bc602d34c5a5c2a13f492f432dbe.

So my hope is that any unix tools would just depend on the "kernel" - not the Libc. Definitely want to investigate whether there is a way to patch musl-* to work with glibc.

We should probably change the condition from ```hostPlatform.isMusl``` to ```!hostPlatform.libc.isGNU``` but leaving it for now so we don't accidentally break anything more.
