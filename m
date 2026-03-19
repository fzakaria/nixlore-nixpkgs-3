From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnet-sdk: add withWorkloads support
Date: Thu, 19 Mar 2026 16:28:22 +0000
Message-ID: <498033.rc2961254090@nixpkgs.nixlore.dev>
In-Reply-To: <498033.patch.04e8f6e9fbee@nixpkgs.nixlore.dev>
References: <498033@nixpkgs.nixlore.dev> <498033.patch.04e8f6e9fbee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498033#discussion_r2961254090
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260319162822.cXYAXrWHfstTTY-oqlpZjgWdC_ck1ZcIt9pyiGX1Ivg@z>

> diff --git a/pkgs/development/compilers/dotnet/with-workloads.nix b/pkgs/development/compilers/dotnet/with-workloads.nix
> @@ -0,0 +1,238 @@
> [...]
> +    ) workloadIds
> +  );
> +
> +  # Look up each pack's fetch info from the hash table.
> +  packInfos = map (key: workloadData.packHashes.${key}) resolvedPackKeys;
> +
> +  # Fetch each pack as a nupkg and install it into the packs root layout.
> +  mkPack =

this looks like it should be based on `fetchNupkg`
