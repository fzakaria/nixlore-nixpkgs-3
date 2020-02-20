From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sycl-info: init at unstable-2019-11-19
Date: Thu, 20 Feb 2020 17:10:26 +0000
Message-ID: <73723.rc382137981@nixpkgs.nixlore.dev>
In-Reply-To: <73723.patch.c80475264f5e@nixpkgs.nixlore.dev>
References: <73723@nixpkgs.nixlore.dev> <73723.patch.c80475264f5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73723#discussion_r382137981
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/doctest/default.nix b/pkgs/development/libraries/doctest/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "onqtam";
> +    repo = "doctest";
> +    rev = version;
> +    sha256 = "0rddlzhnv0f5036q0m0p019pismka7sx6x8cnzk65sk77b1dsbhg";
> +  };
> +
> +  nativeBuildInputs = [ installShellFiles cmake ];

is installShellFiles even being used?
```
$ tree ./results/doctest
./results/doctest
├── include
│   └── doctest
│       └── doctest.h
└── lib
    └── cmake
        └── doctest
            ├── doctestAddTests.cmake
            ├── doctest.cmake
            ├── doctestConfig.cmake
            ├── doctestConfigVersion.cmake
            └── doctestTargets.cmake

5 directories, 6 files
```
