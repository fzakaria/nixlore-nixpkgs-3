From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duti: init at 1.5.4pre
Date: Thu, 20 Jul 2017 18:33:32 +0000
Message-ID: <27376.rc128596551@nixpkgs.nixlore.dev>
In-Reply-To: <27376.patch.9111b533257d@nixpkgs.nixlore.dev>
References: <27376@nixpkgs.nixlore.dev> <27376.patch.9111b533257d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27376#discussion_r128596551
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/duti/default.nix b/pkgs/os-specific/darwin/duti/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "moretension";
> +    repo = pname;
> +    rev = "7dbcae86f99fedef5a6c4311f032a0f1ca0539cc";
> +    sha256 = "1z9sa0yk87vs57d5338y6lvm1v1vvynxb7dy1x5aqzkcr0imhljl";
> +  };
> +  nativeBuildInputs = [autoreconfHook];
> +  buildInputs = [darwin.apple_sdk.frameworks.ApplicationServices];

The binary segfaults, we should fix the reference to CoreFoundation until https://github.com/NixOS/nixpkgs/issues/24693 is fixed.
(I suspect that's the issue)
