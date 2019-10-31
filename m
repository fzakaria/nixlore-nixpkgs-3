From: "exFalso" <exFalso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add SGX packages
Date: Thu, 31 Oct 2019 15:53:56 +0000
Message-ID: <71529.rc341221146@nixpkgs.nixlore.dev>
In-Reply-To: <71529.rc339317289@nixpkgs.nixlore.dev>
References: <71529@nixpkgs.nixlore.dev> <71529.rc339317289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71529#discussion_r341221146
X-GitHub-Login: exFalso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13209,6 +13209,7 @@ in
>    protobuf3_7 = callPackage ../development/libraries/protobuf/3.7.nix { };
>    protobuf3_6 = callPackage ../development/libraries/protobuf/3.6.nix { };
>    protobuf3_1 = callPackage ../development/libraries/protobuf/3.1.nix { };
> +  protobuf3_0 = callPackage ../development/libraries/protobuf/3.0.nix { };
>    protobuf2_5 = callPackage ../development/libraries/protobuf/2.5.nix { };

Currently the package is using an existing .deb that is compiled/packaged by Intel and linked against this specific protobuf version.

One solution to this would be to build the service from source, but from experience this may take longer to tweak, and it adds quite a bit of build time. (This is why I went for re-packaging the .deb)
