From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.slither-analyzer: fixed dependencies (+1 package)
Date: Tue, 24 Mar 2020 22:39:27 +0000
Message-ID: <82346.rc397504464@nixpkgs.nixlore.dev>
In-Reply-To: <82346.rc391427576@nixpkgs.nixlore.dev>
References: <82346@nixpkgs.nixlore.dev> <82346.rc391427576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82346#discussion_r397504464
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crytic-compile/default.nix b/pkgs/development/python-modules/crytic-compile/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  
> +  nativeBuildInputs = [ makeWrapper ];
> +  propagatedBuildInputs = [ pysha3 setuptools ];
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/crytic-compile \
> +      --prefix PATH : "${lib.makeBinPath [ solc ]}"
> +  '';

because you only wrap the executable, and the python package package has no knowledge of it.

If i had another package which has `propagatedBuildInputs = [ cryptic-compile ];` as a dependenccy, then when I call `$ my_package_exe` and it eventually calls cryptic-compile, which will do something to the effect of `subprocess.check_call("solc" ...)`, then solc won't be present.

If you want the package to do the right thing, you need to patch the call sights inside of only wrapping the entry_points.
