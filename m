From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glances: skip tests on aarch64 and fix build
Date: Fri, 25 Dec 2026 07:44:48 +0000
Message-ID: <607134.rc5053557661@nixpkgs.nixlore.dev>
In-Reply-To: <607134.patch.7432ba740c79@nixpkgs.nixlore.dev>
References: <607134@nixpkgs.nixlore.dev> <607134.patch.7432ba740c79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607134#discussion_r5053557661
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glances/package.nix b/pkgs/by-name/gl/glances/package.nix
> @@ -93,6 +93,20 @@ python3Packages.buildPythonApplication (finalAttrs: {
>      "test_quitting_does_not_wait_for_the_llm_call"
>      # Upstream pipe handling currently fails under the new 4.5.2 sanitization coverage
>      "test_pipe"
> +  ]
> +  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
> +    "test_a_collection_view_is_keyed_by_primary_key"

builds on master without this change (NixOS VM on Apple Silicon, kernel 6.18.71, sandboxed)
