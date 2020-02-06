From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] Flake support
Date: Thu, 06 Feb 2020 17:31:05 +0000
Message-ID: <68897.rc375977759@nixpkgs.nixlore.dev>
In-Reply-To: <68897.patch.fb051f0dece7@nixpkgs.nixlore.dev>
References: <68897@nixpkgs.nixlore.dev> <68897.patch.fb051f0dece7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68897#discussion_r375977759
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/nixos-container/nixos-container.pl b/pkgs/tools/virtualization/nixos-container/nixos-container.pl
> @@ -326,19 +359,35 @@ sub safeRemoveTree {
> [...]
>  
> -    # FIXME: may want to be more careful about clobbering the existing
> -    # configuration.nix.
> -    if ((defined $extraConfig && $extraConfig ne "") ||
> -         (defined $configFile && $configFile ne "")) {
> -        writeNixOSConfig $nixosConfigFile;
> +    # Unless overriden on the command line, rebuild the flake recorded
> +    # in the container config file. FIXME: read the container config

fixme: read the container config in a more sensible way
