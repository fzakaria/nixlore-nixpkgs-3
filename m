From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.muffin: init at 4.4.2
Date: Wed, 18 Mar 2020 12:47:10 +0000
Message-ID: <78117.rc394319441@nixpkgs.nixlore.dev>
In-Reply-To: <78117.patch.d2e24da576bc@nixpkgs.nixlore.dev>
References: <78117@nixpkgs.nixlore.dev> <78117.patch.d2e24da576bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78117#discussion_r394319441
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/muffin/default.nix b/pkgs/desktops/cinnamon/muffin/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +    # backport patch that disables wayland components via build flags
> +    (fetchpatch { # https://github.com/linuxmint/muffin/pull/548#issuecomment-578316820
> +      url = "https://github.com/linuxmint/muffin/commit/f78bf5b309b3d306848f47cc241b31e9399999a7.patch";
> +      sha256 = "1c79aa9w2v23xlz86x3l42pavwrqx5d6nmfd9nms29hjsk8mpf4i";
> +    })
> +    # mute some warnings that caused build failures
> +    (fetchpatch { # https://github.com/linuxmint/muffin/issues/535#issuecomment-536917143
> +      url = "https://src.fedoraproject.org/rpms/muffin/blob/master/f/0001-fix-warnings-when-compiling.patch";

Needs to be pinned to a specific commit rather than master or it can change.
Should link to a raw patch or changes in the HTML structure can break the patch in a ways `fetchpatch` cannot clean.

https://src.fedoraproject.org/rpms/muffin/raw/6b0af3a22173e374804371a1cca74e23d696dd37/f/0001-fix-warnings-when-compiling.patch
