From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] guix: init at 1.1.0
Date: Thu, 07 May 2020 17:46:25 +0000
Message-ID: <85463.rc421682775@nixpkgs.nixlore.dev>
In-Reply-To: <85463.patch.53da894468ee@nixpkgs.nixlore.dev>
References: <85463@nixpkgs.nixlore.dev> <85463.patch.53da894468ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85463#discussion_r421682775
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-git/default.nix b/pkgs/development/guile-modules/guile-git/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    buildInputs = [ guile ];
> +  };
> +in stdenv.mkDerivation rec {
> +  pname = "guile-git";
> +  version = "0.3.0";
> +
> +  src = fetchFromGitLab {
> +    owner = pname;

```suggestion
    owner = "guile-git";
```

The owner happens to match `pname`, but the two values don't change together. Preferably `repo` should be explicit as well.
