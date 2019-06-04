From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/azure: revamp, make it easy to do ongoing maintenance
Date: Tue, 04 Jun 2019 07:15:48 +0000
Message-ID: <62635.rc290156081@nixpkgs.nixlore.dev>
In-Reply-To: <62635.patch.d089806096c9@nixpkgs.nixlore.dev>
References: <62635@nixpkgs.nixlore.dev> <62635.patch.d089806096c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62635#discussion_r290156081
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/azure/README.md b/nixos/maintainers/scripts/azure/README.md
> @@ -0,0 +1,79 @@
> [...]
> +2. From `<nixpkgs>/nixos/maintainers/scripts/azure`, run `./images-ensure.vhd`. This will ensure all images are built and re-upload them all.
> +3. You should manually update `azure-images.nix` with the uploaded image URLs.
> +
> +```bash
> +nvim ./../../../modules/virtualisation/azure-images.nix
> +export AZURE_SUBSCRIPTION_ID="<production NixOS subscription ID>"
> +export AZURE_RESOURCE_GROUP="NIXOS_PRODUCTION"
> +export AZURE_STORAGE_ACCOUNT="nixosofficial"

Will need to update these when we get the subscription info.
The official account might be a legacy SA in a non-RG, in which case we can try to move it or maybe just make a new "official" storage account, especially since I didn't pull over the very old images anyway.
