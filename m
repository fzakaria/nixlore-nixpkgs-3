From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Chromium updates with GN build
Date: Thu, 03 Nov 2016 10:48:48 +0000
Message-ID: <20120.rc86318590@nixpkgs.nixlore.dev>
In-Reply-To: <20120.patch.090cd7091c93@nixpkgs.nixlore.dev>
References: <20120@nixpkgs.nixlore.dev> <20120.patch.090cd7091c93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20120#discussion_r86318590
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -195,22 +165,17 @@ let
> [...]
> -
>        # This is to ensure expansion of $out.
>        libExecPath="${libExecPath}"
> -      python build/linux/unbundle/replace_gyp_files.py ${gypFlags}
> -      python build/gyp_chromium -f ninja --depth . ${gypFlags}
> +      python build/linux/unbundle/replace_gn_files.py \
> +        --system-libraries ${toString gnSystemLibraries}
> +      gn gen --args=${escapeShellArg gnFlags} out/Release

I think the mentioned build failure is triggered here, but I am not quite sure.
