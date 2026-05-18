From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastflowlm: init at 1.0.16
Date: Mon, 18 May 2026 21:46:52 +0000
Message-ID: <513841.rc3262395517@nixpkgs.nixlore.dev>
In-Reply-To: <513841.patch.cdd4c5241eae@nixpkgs.nixlore.dev>
References: <513841@nixpkgs.nixlore.dev> <513841.patch.cdd4c5241eae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513841#discussion_r3262395517
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260518214652.giLJZ-C9oBKUGjG6P8qliUH4TlxAoiB4z0MZEXfXgho@z>

> diff --git a/pkgs/by-name/xr/xrt/xdna.nix b/pkgs/by-name/xr/xrt/xdna.nix
> @@ -0,0 +1,134 @@
> [...]
> +  xrt-amdxdna-plugin = stdenv.mkDerivation {
> +    pname = "xrt-amdxdna-plugin";
> +    version = xrt.version;
> +
> +    src = fetchFromGitHub {
> +      owner = "amd";
> +      repo = "xdna-driver";
> +      rev = xrt.version;

```suggestion
      tagv = xrt.version;
```
