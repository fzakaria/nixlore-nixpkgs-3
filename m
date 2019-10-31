From: "exFalso" <exFalso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add SGX packages
Date: Thu, 31 Oct 2019 15:56:50 +0000
Message-ID: <71529.rc341222939@nixpkgs.nixlore.dev>
In-Reply-To: <71529.rc339317256@nixpkgs.nixlore.dev>
References: <71529@nixpkgs.nixlore.dev> <71529.rc339317256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71529#discussion_r341222939
X-GitHub-Login: exFalso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15748,6 +15749,13 @@ in
> [...]
>    intel-ocl = callPackage ../os-specific/linux/intel-ocl { };
>  
> +  intel-aesmd = callPackage ../os-specific/linux/intel-aesmd/2.7.0.nix { };
> +  intel-aesmd2_3_1 = callPackage ../os-specific/linux/intel-aesmd/2.3.1.nix { };
> +  intel-aesmd2_4_0 = callPackage ../os-specific/linux/intel-aesmd/2.4.0.nix { };
> +  intel-aesmd2_5_0 = callPackage ../os-specific/linux/intel-aesmd/2.5.0.nix { };
> +  intel-aesmd2_6_0 = callPackage ../os-specific/linux/intel-aesmd/2.6.0.nix { };
> +  intel-aesmd2_7_0 = callPackage ../os-specific/linux/intel-aesmd/2.7.0.nix { };

The protocol has changed through these versions, and the latest release of https://crates.io/crates/aesm-client which interfaces with aesmd only works up to 2.4.0. This is why I added these alternative versions and not just the latest one.
