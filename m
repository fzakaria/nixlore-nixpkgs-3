From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: Factoring out unfree non-redistributable vs. unfree redistributale licenses
Date: Sun, 23 Sep 2018 18:14:41 +0000
Message-ID: <47237.rc219706879@nixpkgs.nixlore.dev>
In-Reply-To: <47237.patch.430a713dda2f@nixpkgs.nixlore.dev>
References: <47237@nixpkgs.nixlore.dev> <47237.patch.430a713dda2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47237#discussion_r219706879
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -387,6 +387,14 @@ lib.mapAttrs (n: v: v // { shortName = n; }) rec {
> [...]
>  
> +  # Proprietary binaries; free to redistribute without modification.
> +  issl = {
> +    fullName = "Intel Simplified Software License";
> +    url = https://software.intel.com/en-us/license/intel-simplified-software-license;
> +    free = false;
> +    redistributable = true;
> +  };

An example of attaching the correct metadata to the actual license.
