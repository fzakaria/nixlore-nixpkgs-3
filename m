From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.qiskit-aqua: init at 0.6.5
Date: Fri, 03 Apr 2020 20:19:00 +0000
Message-ID: <83447.rc403302075@nixpkgs.nixlore.dev>
In-Reply-To: <83447.rc403264921@nixpkgs.nixlore.dev>
References: <83447@nixpkgs.nixlore.dev> <83447.rc403264921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83447#discussion_r403302075
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qiskit-aqua/default.nix b/pkgs/development/python-modules/qiskit-aqua/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +
> +    # following tend to be slow tests
> +    "--ignore-glob=*vqc.py"
> +    "--ignore-glob=*hhl.py"
> +    "--ignore-glob=*qgan.py"
> +  ];
> +  disabledTests = [
> +    # Disabled due to missing pyscf

I tried packaging pyscf in #78872, and myself & jonringer ended up deciding that it's being too difficult/ugly to package (issue mostly coming down to ``pyscf`` tests being very slow, failures difficult to diagnose, and long list of disabled tests that is hard to maintain). I can add note to that effect in code.
