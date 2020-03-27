From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.qiskit-aer: init at 0.4.1
Date: Fri, 27 Mar 2020 18:58:02 +0000
Message-ID: <80662.rc399477855@nixpkgs.nixlore.dev>
In-Reply-To: <80662.patch.53c2e0070097@nixpkgs.nixlore.dev>
References: <80662@nixpkgs.nixlore.dev> <80662.patch.53c2e0070097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80662#discussion_r399477855
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qiskit-aer/default.nix b/pkgs/development/python-modules/qiskit-aer/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +    # remove dependency on PyPi cmake package, which isn't in Nixpkgs
> +    substituteInPlace setup.py --replace "'cmake'" ""
> +  '';
> +
> +  # Move out of build dir to source dir to run setup.py
> +  postConfigure = ''
> +    cd ..
> +  '';

```suggestion
  dontUseCmakeConfigure = true;
```
also prevents cmake from being called once by the hook, and again by the setup.py
