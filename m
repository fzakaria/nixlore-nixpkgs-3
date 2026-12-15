From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastflowlm: init at 1.0.16
Date: Tue, 15 Dec 2026 14:55:05 +0000
Message-ID: <513841.rc4931406612@nixpkgs.nixlore.dev>
In-Reply-To: <513841.rc3708084847@nixpkgs.nixlore.dev>
References: <513841@nixpkgs.nixlore.dev> <513841.rc3708084847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513841#discussion_r4931406612
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xrt/xdna.nix b/pkgs/by-name/xr/xrt/xdna.nix
> @@ -0,0 +1,143 @@
> [...]
> +
> +    __structuredAttrs = true;
> +    strictDeps = true;
> +
> +    src = fetchFromGitHub {
> +      owner = "amd";
> +      repo = "xdna-driver";
> +      tag = xrt.version;

Added the nixpkgs-update skip comment to xrt and xrt-plugin-amdxdna:

```
# nixpkgs-update: no auto update
# updated together with xrt-plugin-amdxdna, which reuses this version as its source tag
```

Also removed `passthru.skipBulkUpdate` because it is Python only.
