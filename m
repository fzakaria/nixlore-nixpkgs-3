From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mcap-ros2-support: init at 0.6.0; python3Packages.rosbag-resurrector: init at 0.9.0; rosbag-resurrector: init at 0.9.0
Date: Sun, 20 Dec 2026 15:21:22 +0000
Message-ID: <520196.rc4993627023@nixpkgs.nixlore.dev>
In-Reply-To: <520196.rc4993601054@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev> <520196.rc4993601054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196#discussion_r4993627023
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

OK Because in an earlier diff you wrote "always crash":

https://github.com/user-attachments/assets/0ca370b8-d598-4d38-b093-f534f183d4e5
```suggestion
    # 3 Flaky tests
```
The `3` makes it easier to know that we are talking about only 3 of the following disabled tests (maybe more will be added in the future)...
