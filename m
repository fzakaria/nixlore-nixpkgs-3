From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencode-browse: init at 0.4.0
Date: Tue, 10 Nov 2026 19:48:37 +0000
Message-ID: <585097.rc4529721079@nixpkgs.nixlore.dev>
In-Reply-To: <585097.rc4528962474@nixpkgs.nixlore.dev>
References: <585097@nixpkgs.nixlore.dev> <585097.rc4528962474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585097#discussion_r4529721079
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261110194837.r3n4LT9tQlqNdMrapUdkw-U8irWMAvg0wJ7WbSfcrAM@z>

> diff --git a/pkgs/by-name/op/opencode-browse/package.nix b/pkgs/by-name/op/opencode-browse/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +  pixelmatch = fetchurl {
> +    url = "https://registry.npmjs.org/pixelmatch/-/pixelmatch-7.2.0.tgz";
> +    hash = "sha512-xhcb4yHu9sM/G7foGzoLtXYcC0zHEaOXXjRKhGup0fw78Nf2Tkiapv4EQyMzrbcmQPsllAI7DbFY2UT7PlI9Pg==";
> +  };
> +  pngjs = fetchurl {
> +    url = "https://registry.npmjs.org/pngjs/-/pngjs-7.0.0.tgz";
> +    hash = "sha512-LKWqWJRhstyYo9pGvgor/ivk2w94eSjE3RGVuzLGlr3NmD8bf7RcYGze1mNdEHRP6TRP6rMuDHk5t44hnTRyow==";
> +  };

Done in ab469298: the package now uses `buildNpmPackage` with the published npm tarball as `src`. Upstream does not ship a `package-lock.json`, so one generated from the dependency versions pinned by their `package.json` is vendored next to the expression and copied in `postPatch`; `npmDepsHash` pins the dependency set. The tarball already contains the built `dist/` bundle, so the package sets `dontNpmBuild = true` (upstream's build script needs bun). `npm ci --ignore-scripts` avoids running dependency lifecycle scripts, and the bin wrappers keep `OPENCODE_BROWSER_AUTO_UPDATE=off`. Built and install-checked locally on x86_64-linux.
