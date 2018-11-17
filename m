From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: fix for swapless kernels
Date: Sat, 17 Nov 2018 01:52:19 +0000
Message-ID: <49835.rc234391180@nixpkgs.nixlore.dev>
In-Reply-To: <49835.patch.ce65df3a3643@nixpkgs.nixlore.dev>
References: <49835@nixpkgs.nixlore.dev> <49835.patch.ce65df3a3643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49835#discussion_r234391180
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -314,14 +314,16 @@ sub findStableDevPath {
>  
>  # Generate the swapDevices option from the currently activated swap
>  # devices.
> -my @swaps = read_file("/proc/swaps");
> -shift @swaps;
> +my @swaps = read_file("/proc/swaps", err_mode => 'carp');

Because I just spent 10 minutes trying to find the docs on this:

> The err_mode option has three possible values: quiet, carp, or the default, croak. In quiet mode, all errors will be silent. In carp mode, all errors will be emitted as warnings. And, in croak mode, all errors will be emitted as exceptions. Take a look at Try::Tiny or Syntax::Keyword::Try to see how to catch exceptions.

From https://metacpan.org/pod/File::Slurp#read_file
