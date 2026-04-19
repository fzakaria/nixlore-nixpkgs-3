From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glide-browser: init
Date: Sun, 19 Apr 2026 19:47:27 +0000
Message-ID: <447604.rc3107404697@nixpkgs.nixlore.dev>
In-Reply-To: <447604.patch.9af986d5defb@nixpkgs.nixlore.dev>
References: <447604@nixpkgs.nixlore.dev> <447604.patch.9af986d5defb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447604#discussion_r3107404697
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260419194727.CwI5ge_wfSykmXwLSYONxRYNMFVuHrdDeoOYXN7oa7o@z>

> diff --git a/pkgs/by-name/gl/glide-browser/package.nix b/pkgs/by-name/gl/glide-browser/package.nix
> @@ -0,0 +1,144 @@
> [...]
> +    url = "mirror://mozilla/firefox/releases/${firefoxVersion}/source/firefox-${firefoxVersion}.source.tar.xz";
> +    hash = "sha512-kQNOnnx+d9ktBOC9ouThc1sJ3suOeC1K0d5H/j7Yp0rQdRSGTp93eidGsPqB7VbGDAP0majemRCgBhtZEVbZIg==";
> +  };
> +
> +  patchedSrc = stdenv.mkDerivation (finalAttrs: {
> +    pname = "firefox-glide-browser-src-patched";
> +    version = glideVersion;
> +    GLIDE_REVISION = glideRevision;

Is this an environment variable?  If so, please use `env.GLIDE_REVISION` instead.
