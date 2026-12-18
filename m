From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python314Packages.mcap: init at 1.7.0;python314Packages.mcap-ros2-support: init at 0.6.0; python314Packages.rosbag-resurrector: init at 0.9.0;
Date: Fri, 18 Dec 2026 15:01:42 +0000
Message-ID: <520196.rc4979124786@nixpkgs.nixlore.dev>
In-Reply-To: <520196.rc4975850897@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev> <520196.rc4975850897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196#discussion_r4979124786
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218150142._XycKsjFpWZqcay5EmxU6J3vJ-CcxC5BjKBoDrgIQng@z>

> diff --git a/pkgs/development/python-modules/rosbag-resurrector/default.nix b/pkgs/development/python-modules/rosbag-resurrector/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +  enabledTestPaths = [ "tests/" ];
> +
> +  pythonImportsCheck = [ "resurrector" ];
> +
> +  passthru.tests.version = testers.testVersion {
> +    package = finalAttrs.finalPackage;
> +    command = "resurrector --version";
> +  };

that's the default for [buildPythonPackage](https://nixos.org/manual/nixpkgs/stable/#versioncheckhook) according to the docs. Therefore, I can remove this passthru.
