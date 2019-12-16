From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiorun: init at 2019.11.1
Date: Mon, 16 Dec 2019 22:21:11 +0000
Message-ID: <75797.rc358497174@nixpkgs.nixlore.dev>
In-Reply-To: <75797.patch.0683811d8ff5@nixpkgs.nixlore.dev>
References: <75797@nixpkgs.nixlore.dev> <75797.patch.0683811d8ff5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75797#discussion_r358497174
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiorun/default.nix b/pkgs/development/python-modules/aiorun/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "cjrh";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "04p3sci6af6qqfkcqamsqhmqqrigcwvl4bmx8yv5ppvkyq39pxi7";
> +  };
> +

sorry, the `/homeless-shelter` error was actually during flit build step
```suggestion
    # allow for writable directory for darwin
  preBuild = ''
    export HOME=$TMPDIR
  '';
```
