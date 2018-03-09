From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] prepare for a swtich to `libcardiacarrest`
Date: Fri, 09 Mar 2018 18:20:28 +0000
Message-ID: <36657.rc173527337@nixpkgs.nixlore.dev>
In-Reply-To: <36657.patch.23e2ea9cbabe@nixpkgs.nixlore.dev>
References: <36657@nixpkgs.nixlore.dev> <36657.patch.23e2ea9cbabe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36657#discussion_r173527337
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/packages.nix b/pkgs/applications/networking/browsers/firefox/packages.nix
> @@ -1,6 +1,17 @@
> [...]
> +
> +  common = opts: callPackage (import ./common.nix opts);
> +
> +  nixpkgsPatches = [
> +    ./env_var_for_system_dir.patch
> +
> +    # this one is actually an omnipresent bug
> +    ./fix-pa-context-connect-retval.patch

Could you please add a link to upstream (Mozilla) issue?
