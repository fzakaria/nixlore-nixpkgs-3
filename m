From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hail: Add NixOS module
Date: Mon, 21 Aug 2017 21:01:02 +0000
Message-ID: <28442.rc134330449@nixpkgs.nixlore.dev>
In-Reply-To: <28442.patch.036fc8cf8344@nixpkgs.nixlore.dev>
References: <28442@nixpkgs.nixlore.dev> <28442.patch.036fc8cf8344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28442#discussion_r134330449
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/hail.nix b/nixos/modules/services/continuous-integration/hail.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  ###### interface
> +
> +  options.services.hail = {
> +    enable = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = "Enable Hail Auto Update Service.";

Can you provide a better description.  I think this is likely to be one of the most useful option, but the current description does not help at discovering this service, nor how it can be used to automatically poll for updates.
