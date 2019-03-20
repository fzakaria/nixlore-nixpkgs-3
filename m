From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update Vulkan packages
Date: Wed, 20 Mar 2019 23:51:24 +0000
Message-ID: <55959.c475071466@nixpkgs.nixlore.dev>
In-Reply-To: <55959@nixpkgs.nixlore.dev>
References: <55959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55959#issuecomment-475071466
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In all-packages.nix:
```nix
glslang = callPackage ../development/compilers/glslang {
  spirv-tools = spirv-tools.overrideAttrs (_: {
    src = fetchFromGitHub { ... };
  });
  spirv-headers = spirv-tools.overrideAttrs (_: {
    src = fetchFromGitHub { ... };
  });
};
```
Then glslang/default.nix would be totally conventional.
