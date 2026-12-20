From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mcap-ros2-support: init at 0.6.0; python3Packages.rosbag-resurrector: init at 0.9.0; rosbag-resurrector: init at 0.9.0
Date: Sun, 20 Dec 2026 15:17:08 +0000
Message-ID: <520196.rc4993610623@nixpkgs.nixlore.dev>
In-Reply-To: <520196.rc4993601054@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev> <520196.rc4993601054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196#discussion_r4993610623
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220151708.KxcwH44qRZlamxIVsB0mSiYGNWSPVBI5H4F8CfEcnU8@z>

> diff --git a/pkgs/development/python-modules/rosbag-resurrector/default.nix b/pkgs/development/python-modules/rosbag-resurrector/default.nix
> @@ -0,0 +1,124 @@
> [...]
> +  nativeCheckInputs = [
> +    psutil
> +    pytest-asyncio
> +    pytestCheckHook
> +  ];
> +
> +  disabledTests = [
> +    # the following are disabled, because they're flaky

Yes, they succeeded. The first time, I built the package three times in a row. Two out of three times, the tests succeeded. It's like rolling a dice with them. To be honest, converting them into a passthru test doesn't seem like a good idea afterwards. It could lead people to try to fix them, only to realise that they sometimes work.
