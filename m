From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/rasdaemon: init with 0.6.7
Date: Tue, 19 Oct 2021 19:02:41 +0000
Message-ID: <85039.rc732163314@nixpkgs.nixlore.dev>
In-Reply-To: <85039.rc732082494@nixpkgs.nixlore.dev>
References: <85039@nixpkgs.nixlore.dev> <85039.rc732082494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85039#discussion_r732163314
X-GitHub-Login: danderson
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

Ah, yes, my mistake: I _want_ to switch my Ryzen desktop to ECC, but I haven't yet. So amd64_edac doesn't load, because no ECC device to report on :facepalm:

I'll still test on my Xeon servers, which definitely have ECC (one of them was throwing errors, which is why I started looking for rasdaemon :) )
