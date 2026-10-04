From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gz-tools: set setup-hook for plugins; sdformat: init at 16.1.0
Date: Sun, 04 Oct 2026 18:02:33 +0000
Message-ID: <432526.rc4178717133@nixpkgs.nixlore.dev>
In-Reply-To: <432526.patch.9f0f66dec212@nixpkgs.nixlore.dev>
References: <432526@nixpkgs.nixlore.dev> <432526.patch.9f0f66dec212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432526#discussion_r4178717133
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261004180233.AMAv12hOiV9muowf0u3WGvZ-t34T0_drpf3FcQCr1FA@z>

> diff --git a/pkgs/by-name/sd/sdformat/package.nix b/pkgs/by-name/sd/sdformat/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +  strictDeps = true;
> +
> +  passthru = {
> +    updateScript = nix-update-script {
> +      attrPath = "sdformat";
> +    };
> +    tests.version = testers.testVersion;

I would prefer `versionCheckHook` over this.
