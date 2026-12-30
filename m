From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan: 2.32.0 -> 2.36.0
Date: Wed, 30 Dec 2026 23:15:15 +0000
Message-ID: <607940.rc5104067323@nixpkgs.nixlore.dev>
In-Reply-To: <607940.patch.7b9c4c33d924@nixpkgs.nixlore.dev>
References: <607940@nixpkgs.nixlore.dev> <607940.patch.7b9c4c33d924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607940#discussion_r5104067323
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/conan/package.nix b/pkgs/by-name/co/conan/package.nix
> @@ -101,6 +113,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
>      "test_xcrun_in_tool_requires"
>      # Requires gcc to run
>      "test_qbsprofile_rcflags"
> +    # Requires cmake executable on PATH
> +    "test_fix_shared_install_name_prefix"

Maybe add it to `nativeInstallCheckInputs`?
