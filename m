From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.unittestCheckHook: add some structural flag support
Date: Tue, 27 Oct 2026 02:22:37 +0000
Message-ID: <525430.rc4384497779@nixpkgs.nixlore.dev>
In-Reply-To: <525430.rc4380369592@nixpkgs.nixlore.dev>
References: <525430@nixpkgs.nixlore.dev> <525430.rc4380369592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525430#discussion_r4384497779
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027022237.abKAq4tgCaIvqSzKfI28hgtVOh07pVLwMMYAzMeOomA@z>

> diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
> @@ -485,12 +485,83 @@ in
> [...]
> +            };
> +            test-khanaa-disabledTests = test-khanaa.overrideAttrs {
> +              pname = "test-unittestCheckHook-disabledTests";
> +              disabledTests = [
> +                "test_general"
> +                "test_setting_form"
> +              ];
> +            };

You are right. The current `disabledTests` implementation and the previous `clize` way of implementation is inherently wrong. I'll drop disabledTests for now.
