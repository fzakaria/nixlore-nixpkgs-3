From: "Peter3579" <Peter3579@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.slycot: init at 0.7.1
Date: Sat, 15 Aug 2026 06:34:38 +0000
Message-ID: <421765.rc3788742844@nixpkgs.nixlore.dev>
In-Reply-To: <421765.rc3763147240@nixpkgs.nixlore.dev>
References: <421765@nixpkgs.nixlore.dev> <421765.rc3763147240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421765#discussion_r3788742844
X-GitHub-Login: Peter3579
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260815063438.L--m9-PWEEAf8wn6BeToquJNRiQuTXvf_LF-6Q2In_g@z>

> diff --git a/pkgs/development/python-modules/slycot/default.nix b/pkgs/development/python-modules/slycot/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytest-timeout
> +    pytestCheckHook
> +  ];
> +
> +  pytestFlags = [ "${placeholder "out"}/${python.sitePackages}/slycot/tests" ];

Thanks for the review. Got it finally working with: 
 
 ```
 postInstall = ''
    pythonRemoveTestsDir
  '';

  preCheck = ''
    rm -rf slycot
  '';

  pytestFlags = [
    "--pyargs"
    "slycot"
  ];
```
