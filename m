From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bandwhich: init at 0.6.0
Date: Tue, 31 Dec 2019 12:18:37 +0000
Message-ID: <76689.rc362205790@nixpkgs.nixlore.dev>
In-Reply-To: <76689.rc362205262@nixpkgs.nixlore.dev>
References: <76689@nixpkgs.nixlore.dev> <76689.rc362205262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76689#discussion_r362205790
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/bandwhich.nix b/nixos/modules/programs/bandwhich.nix
> @@ -0,0 +1,29 @@
> [...]
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = with pkgs; [ bandwhich ];
> +    security.wrappers.bandwhich = {
> +      source = "${pkgs.bandwhich}/bin/bandwhich";
> +      capabilities = "cap_net_raw,cap_net_admin+ep";

It adds both capabilities to the effective and permitted capability set: https://jlk.fjfi.cvut.cz/arch/manpages/man/capabilities.7#Thread_capability_sets

Which means that the current process can use those.
