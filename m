From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clion,rider: 2026.2.* -> 2026.3.2
Date: Sun, 20 Dec 2026 17:24:57 +0000
Message-ID: <605129.rc4994132286@nixpkgs.nixlore.dev>
In-Reply-To: <605129.patch.e127004c8072@nixpkgs.nixlore.dev>
References: <605129@nixpkgs.nixlore.dev> <605129.patch.e127004c8072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605129#discussion_r4994132286
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220172457.m1b3FH-kliYrLRPXMwBidAnfPfMELmnfxBCX3soOJP0@z>

> diff --git a/pkgs/by-name/ri/rider/package.nix b/pkgs/by-name/ri/rider/package.nix
> @@ -44,16 +49,24 @@ in
> [...]
> +  autoPatchelfIgnoreMissingDeps = lib.optionals stdenv.hostPlatform.isLinux [ "liblog.so" ];
> +
>    # TODO: Some of these dependencies should probably also be added on Darwin - however it seems that JetBrains bundles them all? Unclear.
>    #       Somebody with a Darwin machine should investigate this.
>    buildInputs =
>      lib.optionals stdenv.hostPlatform.isLinux [
>        # keep-sorted start
> +      curl

Would be great if we could also have these grouped and labeled with libmsalruntime.so.
