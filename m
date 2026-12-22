From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] t3code: split into t3code-cli and t3code-desktop
Date: Tue, 22 Dec 2026 17:22:44 +0000
Message-ID: <605884.rc5021136757@nixpkgs.nixlore.dev>
In-Reply-To: <605884.patch.67714607d6d4@nixpkgs.nixlore.dev>
References: <605884@nixpkgs.nixlore.dev> <605884.patch.67714607d6d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605884#discussion_r5021136757
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222172244.mkzb9FkAN3K9MYGIB2BM6k8qkgjtJNYJM6NXXQfE9f4@z>

> diff --git a/pkgs/by-name/t3/t3code-cli/package.nix b/pkgs/by-name/t3/t3code-cli/package.nix
> @@ -100,7 +100,7 @@ let
>  
>  in
>  symlinkJoin (finalAttrs: {
> -  pname = "t3code";
> +  pname = "t3code-cli";

Could we default the Linux CLI to `chrome-headless-shell` for remote previews? The CLI still pulls in full Chromium by default. T3 uses the headless shell upstream, and nixpkgs already packages it for Playwright on x86_64-linux and aarch64-linux. It would be worth checking that the existing sandboxed browser test passes with that executable.
