From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/certmgr: init
Date: Tue, 07 Aug 2018 17:33:46 +0000
Message-ID: <44556.rc208319619@nixpkgs.nixlore.dev>
In-Reply-To: <44556.rc208009443@nixpkgs.nixlore.dev>
References: <44556@nixpkgs.nixlore.dev> <44556.rc208009443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44556#discussion_r208319619
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/certmgr.nix b/nixos/modules/services/security/certmgr.nix
> @@ -0,0 +1,210 @@
> [...]
> +      ) set));
> +
> +  # If cfg.mkTargetDirs is true,
> +  # .. select all attributes named "path" under declSpecs and resolve their directories for mkdir
> +  preStart = concatStringsSep "\n" [
> +    (optionalString cfg.mkTargetDirs
> +      (concatStringsSep " "
> +        (["mkdir -p"] ++ (uniqueFilter (catDirsRecursive (n: v: n == "path") cfg.declSpecs)))

Changed as part of https://github.com/NixOS/nixpkgs/pull/44556/commits/e77155cbf3eafde44bc923e6f19b0e974a86c8f2. Using `filterAttrsRecursive`. Escaping shell-args. But still using nix for `dirOf`and `unique`, since I don't see the reason for doing this at runtime (in bash)?

Tell me what you think about the overall solution, please :) - after merge of impSpecs and declSpecs, that is.
