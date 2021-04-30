From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scikit-survival: init at 0.11
Date: Fri, 30 Apr 2021 20:06:16 +0000
Message-ID: <82410.rc624161061@nixpkgs.nixlore.dev>
In-Reply-To: <82410.patch.80748d278918@nixpkgs.nixlore.dev>
References: <82410@nixpkgs.nixlore.dev> <82410.patch.80748d278918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82410#discussion_r624161061
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-survival/default.nix b/pkgs/development/python-modules/scikit-survival/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    scikitlearn
> +    scipy
> +  ];
> +
> +  pythonImportsCheck = [ "sksurv" ];
> +
> +  checkInputs = [ pytestCheckHook ];
> +  pytestFlagsArray = [ "tests/" "--durations=20" ];

Both of these are probably redundant in normal operation. I'm OK w/ leaving in durations if desired, but not necessary.
