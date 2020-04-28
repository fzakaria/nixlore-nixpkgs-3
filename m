From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.manticore: init at 0.3.5
Date: Tue, 28 Apr 2020 16:28:05 +0000
Message-ID: <85810.rc416753695@nixpkgs.nixlore.dev>
In-Reply-To: <85810.patch.9bd0d2fa616c@nixpkgs.nixlore.dev>
References: <85810@nixpkgs.nixlore.dev> <85810.patch.9bd0d2fa616c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85810#discussion_r416753695
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manticore/default.nix b/pkgs/development/python-modules/manticore/default.nix
> @@ -38,16 +40,21 @@ buildPythonPackage rec {
> [...]
> -  patchPhase = ''sed -ie s/pyevmasm==0.2.0/pyevmasm/ setup.py'';
> +  postPatch = ''
> +    sed -ie s/pyevmasm==0.2.0/pyevmasm/ setup.py
> +    # Python API is not used in the code, only z3 from PATH
> +    sed -ie s/z3-solver// setup.py
> +    '';
> +
> +  makeWrapperArgs = [ ''--prefix PATH : "${z3}/bin"'' ];

if you want this as a python module, you can't rely on wrapping. Another package may import this and won't have z3 on PATH. You have to do a patch so that the logic which calls the command is passed
