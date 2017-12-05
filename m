From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firmware-linux-nonfree: update
Date: Tue, 05 Dec 2017 13:05:27 +0000
Message-ID: <32340.rc154938057@nixpkgs.nixlore.dev>
In-Reply-To: <32340.patch.d43b41fd5e4a@nixpkgs.nixlore.dev>
References: <32340@nixpkgs.nixlore.dev> <32340.patch.d43b41fd5e4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32340#discussion_r154938057
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/firmware-linux-nonfree/default.nix b/pkgs/os-specific/linux/firmware/firmware-linux-nonfree/default.nix
> @@ -17,28 +17,34 @@ stdenv.mkDerivation rec {
>    # update version to the more recent commit date
>  
>    src = runCommand "firmware-linux-nonfree-src-merged-${version}" {
> -    # When updating this, you need to let it run with a wrong hash, in order to find out the desired hash
> -    baseRev = "bf04291309d3169c0ad3b8db52564235bbd08e30";
> -    iwlRev = "iwlwifi-fw-2017-11-03";
> +    shallowSince = "2017-10-01";

This is only an optimization right?
