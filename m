From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mcap-ros2-support: init at 0.6.0; python3Packages.rosbag-resurrector: init at 0.9.0; rosbag-resurrector: init at 0.9.0
Date: Sun, 20 Dec 2026 12:15:32 +0000
Message-ID: <520196.rc4992895964@nixpkgs.nixlore.dev>
In-Reply-To: <520196.patch.d239189170dc@nixpkgs.nixlore.dev>
References: <520196@nixpkgs.nixlore.dev> <520196.patch.d239189170dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520196#discussion_r4992895964
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220121532.YLhW_p1oyIpPOsA2YvRFVHZWmB1yCMu7-kSVcpQIhls@z>

> diff --git a/pkgs/development/python-modules/rosbag-resurrector/default.nix b/pkgs/development/python-modules/rosbag-resurrector/default.nix
> @@ -0,0 +1,132 @@
> [...]
> +  psutil,
> +  pytest-asyncio,
> +  pytestCheckHook,
> +}:
> +let
> +  flakyTests = [
> +    # the flaky tests would always crash the buildprocess
> +    # thei're needed to be enabled as passthru

The comment refers to all of this list, and it has a typo:

```suggestion
  # The flaky tests would always crash the build process.
  # They are enabled in a `passthru` package
  flakyTests = [
```

Also, not that I see this comment: If these tests _always_ crash the build process, why are they considered flaky?
