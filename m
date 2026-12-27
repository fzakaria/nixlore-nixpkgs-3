From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin-mpv-shim: support darwin
Date: Sun, 27 Dec 2026 05:47:28 +0000
Message-ID: <604033.rc5064736976@nixpkgs.nixlore.dev>
In-Reply-To: <604033.patch.592ed890eb0f@nixpkgs.nixlore.dev>
References: <604033@nixpkgs.nixlore.dev> <604033.patch.592ed890eb0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604033#discussion_r5064736976
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227054728.wNWWVf8-q1W94qOa6rDlnpGEY1na2Qkw92a6_1TS5Cs@z>

> diff --git a/pkgs/by-name/je/jellyfin-mpv-shim/package.nix b/pkgs/by-name/je/jellyfin-mpv-shim/package.nix
> @@ -18,30 +19,46 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
> +    with python3Packages;
> +    [
> +      jellyfin-apiclient-python
> +      python3Packages.mpv
> +      pillow
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isLinux [
> +      pygobject3

Append this to the end of the list to avoid the unnecessary 3-way split.
