From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mcap-ros2-support: init at 0.6.0; python3Packages.rosbag-resurrector: init at 0.9.0; rosbag-resurrector: init at 0.9.0
Date: Sun, 20 Dec 2026 13:53:10 +0000
Message-ID: <520196.rc4993262842@nixpkgs.nixlore.dev>
In-Reply-To: <520196.patch.063fa83802e9@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev> <520196.patch.063fa83802e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196#discussion_r4993262842
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220135310.coCYf6oWm1cyflcvchrVal9AVw6VsBViOs6Geejvj88@z>

> diff --git a/pkgs/development/python-modules/rosbag-resurrector/default.nix b/pkgs/development/python-modules/rosbag-resurrector/default.nix
> @@ -0,0 +1,132 @@
> [...]
> +  # tests
> +  psutil,
> +  pytest-asyncio,
> +  pytestCheckHook,
> +}:
> +let
> +  # the flaky tests would always crash the buildprocess because of a timeout
> +  # thei're induce. They needed to be enabled as passthru

This is a very badly phrased and spelled English... Also, I still don't understand whether these tests pass when they are the only tests you run... How about just removing them unconditionally, and forget about the `passthru.tests.flaky` attribute?
