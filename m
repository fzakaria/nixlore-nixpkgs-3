From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python314Packages.mcap: init at 1.7.0;python314Packages.mcap-ros2-support: init at 0.6.0; python314Packages.rosbag-resurrector: init at 0.9.0;
Date: Fri, 18 Dec 2026 10:01:52 +0000
Message-ID: <520196.rc4975850897@nixpkgs.nixlore.dev>
In-Reply-To: <520196.patch.1a09df7ffeab@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev> <520196.patch.1a09df7ffeab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196#discussion_r4975850897
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218100152.oUhEnIdGTUFk7vRwOqJdpXV4Y_v5-Ye6ie8GBdbXIU8@z>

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

Have you considered `versionCheckHook`?
