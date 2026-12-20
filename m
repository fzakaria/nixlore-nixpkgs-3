From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mcap-ros2-support: init at 0.6.0; python3Packages.rosbag-resurrector: init at 0.9.0; rosbag-resurrector: init at 0.9.0
Date: Sun, 20 Dec 2026 12:16:49 +0000
Message-ID: <520196.rc4992900512@nixpkgs.nixlore.dev>
In-Reply-To: <520196.patch.d239189170dc@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev> <520196.patch.d239189170dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196#discussion_r4992900512
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220121649.h3l9q5POHv8mytmfGCofHlP9K6FL2j7Ma9JOtrpVcWs@z>

> diff --git a/pkgs/development/python-modules/rosbag-resurrector/default.nix b/pkgs/development/python-modules/rosbag-resurrector/default.nix
> @@ -0,0 +1,132 @@
> [...]
> +  ];
> +
> +  disabledTests = flakyTests;
> +  pythonImportsCheck = [ "resurrector" ];
> +
> +  passthru.tests.flaky = finalAttrs.finalPackage.overrideAttrs {
> +    # Keep the non-flaky tests disabled
> +    disabledTests = lib.subtractLists flakyTests flakyTests;

This is wrong. I am pretty sure I wrote earlier:

```suggestion
    disabledTests = lib.subtractLists flakyTests finalAttrs.disabledTests;
```
