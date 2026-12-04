From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gz-tools: set setup-hook for plugins; sdformat: init at 16.1.0
Date: Fri, 04 Dec 2026 22:23:04 +0000
Message-ID: <432526.rc4806696623@nixpkgs.nixlore.dev>
In-Reply-To: <432526.patch.9f0f66dec212@nixpkgs.nixlore.dev>
References: <432526@nixpkgs.nixlore.dev> <432526.patch.9f0f66dec212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432526#discussion_r4806696623
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204222304.KzF5z385trgqm3CwtQEh8HqaIK2g3Psnq56fpyjg6rk@z>

> diff --git a/pkgs/by-name/sd/sdformat/package.nix b/pkgs/by-name/sd/sdformat/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +  passthru = {
> +    updateScript = nix-update-script {
> +      attrPath = "sdformat";
> +    };
> +    tests.version = testers.testVersion {
> +      package = finalAttrs.finalPackage;
> +      command = "${finalAttrs.finalPackage}/libexec/gz/sdformat/gz-sdformat-sdf --version";
> +    }; # sdformat is a library. the `versionCheckHook` wouldn't work

(not blocking but) you can set custom commands for `versionCheckHook` too IIRC
