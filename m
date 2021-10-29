From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/rasdaemon: init with 0.6.7
Date: Fri, 29 Oct 2021 03:54:06 +0000
Message-ID: <85039.rc738915575@nixpkgs.nixlore.dev>
In-Reply-To: <85039.rc732082494@nixpkgs.nixlore.dev>
References: <85039@nixpkgs.nixlore.dev> <85039.rc732082494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85039#discussion_r738915575
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/rasdaemon.nix b/nixos/modules/services/hardware/rasdaemon.nix
> @@ -0,0 +1,171 @@
> [...]
> +      ++ optionals (cfg.testing) [
> +        # edac_core and amd64_edac should get loaded automatically
> +        # i7core_edac may not be, and may not be required, but should load successfully
> +        "edac_core"
> +        "amd64_edac"
> +        "i7core_edac"
> +        "mce-inject"
> +        "aer-inject"

resolving this thread as there's another one about the testing option
and while the `memory_failure` config option could be exposed in this module
that'd mostly be a form of documentation indicating additional config is needed for that functionality
(which the testing option kindof already is...)
and i'm not sure i want a trivial seeming option to cause a kernel rebuild
