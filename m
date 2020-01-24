From: "cust0dian-old" <cust0dian-old@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.glances: fix darwin build
Date: Fri, 24 Jan 2020 10:16:27 +0000
Message-ID: <78404.rc370560557@nixpkgs.nixlore.dev>
In-Reply-To: <78404.patch.93dc12a6d89e@nixpkgs.nixlore.dev>
References: <78404@nixpkgs.nixlore.dev> <78404.patch.93dc12a6d89e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78404#discussion_r370560557
X-GitHub-Login: cust0dian-old
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/glances/default.nix b/pkgs/development/python-modules/glances/default.nix
> @@ -20,19 +20,38 @@ buildPythonPackage rec {
> [...]
> +
> +  # On Darwin this package segfaults due to mismatch of pure and impure
> +  # CoreFoundation. This issues was solved for binaries but for interpreted
> +  # scripts a workaround below is still required.
> +  # Relevant: https://github.com/NixOS/nixpkgs/issues/24693
> +  makeWrapperArgs = lib.optional stdenv.isDarwin [
> +    "--set" "DYLD_FRAMEWORK_PATH" "/System/Library/Frameworks"
> +  ];

Quoting @LnL7 on IRC:

> \<LnL\> yeah, we solved this for binaries but for languages with an interpreter it's still a problem and requires DYLD_FRAMEWORK_PATH in the wrapper
