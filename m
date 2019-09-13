From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/digital-ocean-image: init (rebase)
Date: Fri, 13 Sep 2019 15:11:26 +0000
Message-ID: <66978.rc324240077@nixpkgs.nixlore.dev>
In-Reply-To: <66978.patch.8bba28260af2@nixpkgs.nixlore.dev>
References: <66978@nixpkgs.nixlore.dev> <66978.patch.8bba28260af2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66978#discussion_r324240077
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/digital-ocean-config.nix b/nixos/modules/virtualisation/digital-ocean-config.nix
> @@ -0,0 +1,165 @@
> [...]
> +  imports = [
> +    (modulesPath + "/profiles/qemu-guest.nix")
> +    (modulesPath + "/virtualisation/digital-ocean-init.nix")
> +  ];
> +  options.virtualisation.digitalOcean = with types; {
> +    setRootPassword = mkOption {
> +      type = bool;
> +      default = true;

I'm considering changing this default to `false` because:
1. It's a pretty insecure option, setting the password to something accessible from the metadata server to any unauthenticated user on the system that can access the network.
2. It currently resets the root password on every boot rather than first boot. I should maybe add a path condition to make sure it only ever runs once?
3. DO always tells me my custom images don't support root password setting, so I can't even get it to email me the password to test this. Maybe I'm using the wrong Distribution setting when uploading it?
