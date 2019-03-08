From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update Vulkan packages
Date: Fri, 08 Mar 2019 06:19:03 +0000
Message-ID: <55959.rc263675953@nixpkgs.nixlore.dev>
In-Reply-To: <55959@nixpkgs.nixlore.dev>
References: <55959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55959#discussion_r263675953
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/glslang/base.nix b/pkgs/development/compilers/glslang/base.nix
> @@ -0,0 +1,46 @@
> [...]
> +  inherit version;
> +
> +  src = fetchFromGitHub ({
> +    owner = "KhronosGroup";
> +    repo = "glslang";
> +  } // own-src);
> +
> +  buildInputs = [ cmake python bison jq ];

All of those looks like build-time dependencies in which case:

```suggestion
  nativeBuildInputs = [ cmake python bison jq ];
```
