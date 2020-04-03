From: "petersjt014" <petersjt014@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catcli: init at 0.5.13
Date: Fri, 03 Apr 2020 03:44:12 +0000
Message-ID: <84078.rc402720759@nixpkgs.nixlore.dev>
In-Reply-To: <84078.rc402183915@nixpkgs.nixlore.dev>
References: <84078@nixpkgs.nixlore.dev> <84078.rc402183915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84078#discussion_r402720759
X-GitHub-Login: petersjt014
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

[here's](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/patch-shebangs.sh#L14) where I was pointed to when I asked. Apparently it's recommended to catch subtle path-related bugs (which could come up later if new deps are introduced). I don't think it's doing much now but it's also not harming anything.
