From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Deno: init at 1.0.0
Date: Tue, 19 May 2020 09:15:48 +0000
Message-ID: <87653.rc427153293@nixpkgs.nixlore.dev>
In-Reply-To: <87653.rc427000356@nixpkgs.nixlore.dev>
References: <87653@nixpkgs.nixlore.dev> <87653.rc427000356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87653#discussion_r427153293
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/deno/default.nix b/pkgs/development/web/deno/default.nix
> @@ -0,0 +1,139 @@
> [...]
> +    # Copy over the `librusty_v8.a` file inside target/XYZ/gn_out/obj, symlink not allowed
> +    _rusty_v8_setup "debug" "release" "${arch}/release"
> +  '';
> +
> +  preCheck = ''
> +    # During build HOME is set to /homeless-shelter
> +    # Set home to existing env var TMP dir so tests that write there work correctly
> +    export HOME="$TMP"

Ahh I got the original from here:
https://github.com/NixOS/nixpkgs/blob/b87096c7fbe75d6e43e8e5110347afe962c69963/pkgs/applications/networking/cluster/terraform/default.nix#L37
Updated to match https://nixos.org/nix/manual/#sec-common-env

Thanks :smiley:
