From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.qiskit-aer: init at 0.4.1
Date: Tue, 24 Mar 2020 21:19:58 +0000
Message-ID: <80662.rc397467905@nixpkgs.nixlore.dev>
In-Reply-To: <80662.patch.53c2e0070097@nixpkgs.nixlore.dev>
References: <80662@nixpkgs.nixlore.dev> <80662.patch.53c2e0070097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80662#discussion_r397467905
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qiskit-aer/default.nix b/pkgs/development/python-modules/qiskit-aer/default.nix
> @@ -3,65 +3,87 @@
> [...]
> +  # Needed to find qiskit.providers.aer modules in cython. This exists in GitHub, don't know why it isn't copied by default
> +  postFixup = ''
> +    touch $out/${python.sitePackages}/qiskit/__init__.pxd
> +  '';
> +
> +  # *** Testing ***
> +
> +  pythonImportsCheck = [ "qiskit.providers.aer" "qiskit.providers.aer.backends.qasm_simulator" "qiskit.providers.aer.backends.controller_wrappers" ];

this is getting a little long
```suggestion
  pythonImportsCheck = [ 
    "qiskit.providers.aer" 
    "qiskit.providers.aer.backends.qasm_simulator" 
    "qiskit.providers.aer.backends.controller_wrappers"
  ];
```
