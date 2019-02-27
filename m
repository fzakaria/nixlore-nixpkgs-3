From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] init pythonPackages.firetv for home-assistant
Date: Wed, 27 Feb 2019 17:06:30 +0000
Message-ID: <56324.rc260849835@nixpkgs.nixlore.dev>
In-Reply-To: <56324.patch.273dd192c0af@nixpkgs.nixlore.dev>
References: <56324@nixpkgs.nixlore.dev> <56324.patch.273dd192c0af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56324#discussion_r260849835
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/adb-homeassistant/default.nix b/pkgs/development/python-modules/adb-homeassistant/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    libusb1
> +    rsa
> +    pycryptodome
> +  ];
> +
> +  checkInputs = [ pytest mock ];
> +  checkPhase = ''
> +    py.test adb test

```suggestion
    py.test test
```
adb is just the dir whose coverage they want to compute
