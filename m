From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catcli: init at 0.5.13
Date: Fri, 03 Apr 2020 04:26:15 +0000
Message-ID: <84078.rc402729821@nixpkgs.nixlore.dev>
In-Reply-To: <84078.rc402183915@nixpkgs.nixlore.dev>
References: <84078@nixpkgs.nixlore.dev> <84078.rc402183915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84078#discussion_r402729821
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/catcli/default.nix b/pkgs/tools/filesystems/catcli/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha256 = "04mrkqmm2c8fhi1h1hddc4yh3dqhcvkmcwzhj0ggn34v7wavgb5i";
> +  };
> +
> +  propagatedBuildInputs = [ docopt anytree ];
> +
> +  postPatch = '' patchShebangs . '';

the `fixupPhase` already does this
going by the fact that without this line the wrapped script has a shebang to python in the nix store, i'm guessing it also runs for `buildPythonApplication`
