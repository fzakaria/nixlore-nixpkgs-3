From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixelfed: fix CVE-2026-144668
Date: Tue, 15 Dec 2026 07:15:24 +0000
Message-ID: <602236.rc4925621286@nixpkgs.nixlore.dev>
In-Reply-To: <602236.patch.80cc4e41ceda@nixpkgs.nixlore.dev>
References: <602236@nixpkgs.nixlore.dev> <602236.patch.80cc4e41ceda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602236#discussion_r4925621286
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215071524.63r9q-ZIEfvbErWb7lmpDuhMmVpvU_G6JhyyBH-lGfM@z>

> diff --git a/pkgs/by-name/pi/pixelfed/package.nix b/pkgs/by-name/pi/pixelfed/package.nix
> @@ -39,6 +40,20 @@ phpPackage.buildComposerProject2 (finalAttrs: {
> [...]
> +    # https://github.com/NixOS/nixpkgs/issues/599352
> +    (fetchpatch2 {
> +      name = "matches-actor-url-concern.patch";
> +      url = "https://github.com/pixelfed/pixelfed/commit/d9d2a9d2e6891f6c1269da9c9c4051676e4c7098.patch?full_index=1";
> +      hash = "sha256-5Ob6CcDD4f8lcaCoGj7WU9ZfW2DInDCXqu9xM99RvJM=";
> +    })
> +    (fetchpatch2 {
> +      name = "update-deleteWorker-job.patch";

```suggestion
      name = "CVE-2026-144668_update-deleteWorker-job.patch";
```
