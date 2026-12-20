From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mcap-ros2-support: init at 0.6.0; python3Packages.rosbag-resurrector: init at 0.9.0; rosbag-resurrector: init at 0.9.0
Date: Sun, 20 Dec 2026 15:14:34 +0000
Message-ID: <520196.rc4993601054@nixpkgs.nixlore.dev>
In-Reply-To: <520196.patch.d239189170dc@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev> <520196.patch.d239189170dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196#discussion_r4993601054
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220151434.kU0V8b13DRdKCeFWlWCn4l-rp91GB6CDeZpKa5oqiTE@z>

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

Do you understand the meaning of "flaky"? It means they sometimes pass and sometimes fail, I just don't understand if these tests have ever succeeded for you. Also, please be concise, the fact they are disabled is implied by the code..
