From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.qiskit-aqua: init at 0.6.5
Date: Fri, 03 Apr 2020 21:40:36 +0000
Message-ID: <83447.rc403349845@nixpkgs.nixlore.dev>
In-Reply-To: <83447.patch.2553798f9320@nixpkgs.nixlore.dev>
References: <83447@nixpkgs.nixlore.dev> <83447.patch.2553798f9320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83447#discussion_r403349845
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qiskit-aqua/default.nix b/pkgs/development/python-modules/qiskit-aqua/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +  version = "0.6.5";
> +
> +  disabled = pythonOlder "3.5";
> +
> +  # Pypi's tarball doesn't contain tests
> +  src = fetchFromGitHub {
> +    owner = "Qiskit";
> +    repo = pname;

```suggestion
    repo = "qiskit-aqua";
```

This is an "accidental similarity" (my own term, there's probably a real name for this but I haven't found it yet). While `repo` and `pname` are the same here, they don't necessarily change together. So it would be better to just repeat the name here.
