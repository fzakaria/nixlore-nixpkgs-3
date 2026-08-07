From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gz-tools: set setup-hook for plugins; sdformat: init at 16.1.0
Date: Fri, 07 Aug 2026 15:08:05 +0000
Message-ID: <432526.rc3736724483@nixpkgs.nixlore.dev>
In-Reply-To: <432526.patch.9f0f66dec212@nixpkgs.nixlore.dev>
References: <432526@nixpkgs.nixlore.dev> <432526.patch.9f0f66dec212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432526#discussion_r3736724483
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260807150805.dRY33KUyyvJsUuxwvUUi5XJiDMCSWQzUVpHY-v0c19g@z>

> diff --git a/pkgs/by-name/sd/sdformat/package.nix b/pkgs/by-name/sd/sdformat/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "gazebosim";
> +    repo = "sdformat";
> +    tag = "sdformat${lib.versions.major finalAttrs.version}_${finalAttrs.version}";
> +    hash = "sha256-5EGAypmWiUHvGpAXTIWJi8ChWkafK1li1C0/C1GIfkA=";
> +  };
> +

Needs `__structuredAttrs` and `strictDeps`. Also possibly worth adding `separateDebugInfo`
