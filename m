From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iw4x-launcher: 1.1.6 -> 1.1.8
Date: Tue, 08 Dec 2026 14:28:08 +0000
Message-ID: <599227.rc4842270166@nixpkgs.nixlore.dev>
In-Reply-To: <599227.patch.4e014ea69ddb@nixpkgs.nixlore.dev>
References: <599227@nixpkgs.nixlore.dev> <599227.patch.4e014ea69ddb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599227#discussion_r4842270166
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208142808.zTOZc0TYdFESArnJ9HjQZlcV0igvYNq9ZwB15soC6po@z>

> diff --git a/pkgs/by-name/iw/iw4x-launcher/package.nix b/pkgs/by-name/iw/iw4x-launcher/package.nix
> @@ -1,32 +1,276 @@
> [...]
> +    runHook preConfigure
> +
> +    bpkg create -d build-dir cc config.cxx="$CXX" config.install.root="$out"
> +
> +    runHook postConfigure
> +  '';
> +
> +  # Build phase, where the dependencies need to be injected.

Why are you commenting describing the build phase?
