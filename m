From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-mpv-shim: support darwin
Date: Mon, 28 Dec 2026 19:57:20 +0000
Message-ID: <604033.rc5078206827@nixpkgs.nixlore.dev>
In-Reply-To: <604033.patch.e6ebe920e575@nixpkgs.nixlore.dev>
References: <604033@nixpkgs.nixlore.dev> <604033.patch.e6ebe920e575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604033#discussion_r5078206827
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228195720.7wqSCM2a-lJ3XIf0HtjYmPsDKQEjIlEWmL_hahU_Q4A@z>

> diff --git a/pkgs/by-name/je/jellyfin-mpv-shim/package.nix b/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
> @@ -18,30 +19,35 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
> -    python-mpv-jsonipc
> -    requests
> +  dependencies =
> +    with python3Packages;
> +    [
> +      jellyfin-apiclient-python
> +      python3Packages.mpv
> +      pillow

```suggestion
```
nit
