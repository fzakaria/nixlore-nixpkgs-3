From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bs-platform: init at 6.2.1
Date: Sun, 17 Nov 2019 17:12:17 +0000
Message-ID: <73570.rc347147846@nixpkgs.nixlore.dev>
In-Reply-To: <73570.patch.542f4c577038@nixpkgs.nixlore.dev>
References: <73570@nixpkgs.nixlore.dev> <73570.patch.542f4c577038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73570#discussion_r347147846
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/bs-platform/bs-platform-62.nix b/pkgs/development/compilers/bs-platform/bs-platform-62.nix
> @@ -0,0 +1,55 @@
> [...]
> +  };
> +  oPkgs = ocamlPackages.overrideScope' (self: super: {
> +    inherit ocaml;
> +  });
> +in
> +stdenv.mkDerivation {
> +  inherit src version;
> +  name = "bs-platform-${version}";

```suggestion
  pname = "bs-platform";
```
