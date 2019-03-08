From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update Vulkan packages
Date: Fri, 08 Mar 2019 06:18:05 +0000
Message-ID: <55959.rc263675838@nixpkgs.nixlore.dev>
In-Reply-To: <55959.patch.94b2a0fc6b2d@nixpkgs.nixlore.dev>
References: <55959@nixpkgs.nixlore.dev> <55959.patch.94b2a0fc6b2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55959#discussion_r263675838
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/spirv-headers/default.nix b/pkgs/development/libraries/spirv-headers/default.nix
> @@ -0,0 +1,14 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "KhronosGroup";
> +    repo = "SPIRV-Headers";
> +    rev = "79b6681aadcb53c27d1052e5f8a0e82a981dbf2f"; # from spirv-tools' DEPS
> +    sha256 = "0flng2rdmc4ndq3j71h6wk1ibcjvhjrg2rzd6rv445vcsf0jh2pj";
> +  };
> +
> +  buildInputs = [ cmake ];

```suggestion
  nativeBuildinputs = [ cmake ];
```

please also add some meta attributes.
