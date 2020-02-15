From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dumpasn1: init at unstable-2014-06-26
Date: Sat, 15 Feb 2020 20:53:42 +0000
Message-ID: <80201.rc379855461@nixpkgs.nixlore.dev>
In-Reply-To: <80201.patch.4270ee336430@nixpkgs.nixlore.dev>
References: <80201@nixpkgs.nixlore.dev> <80201.patch.4270ee336430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80201#discussion_r379855461
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/dumpasn1/default.nix b/pkgs/tools/security/dumpasn1/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "clibs";
> +    repo = "dumpasn1";
> +    rev = "a73ca41a1ec1a44e655e98b627e24f91d8ae2477";
> +    sha256 = "06bc3qhf137aj5dd1vjxgnfpd41mg00c9qvgfd5dijzrgfl66fa1";
> +  };
> +
> +  buildPhase = "gcc ./dumpasn1.c";

```suggestion
  buildPhase = "$CC ./dumpasn1.c";
```
to enable other compilers
