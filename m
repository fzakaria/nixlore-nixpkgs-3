From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixelfed: fix CVE-2026-144668
Date: Tue, 15 Dec 2026 07:15:09 +0000
Message-ID: <602236.rc4925619129@nixpkgs.nixlore.dev>
In-Reply-To: <602236.patch.80cc4e41ceda@nixpkgs.nixlore.dev>
References: <602236@nixpkgs.nixlore.dev> <602236.patch.80cc4e41ceda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602236#discussion_r4925619129
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215071509.EPFfX4rp7fDZKRG1wFF_xC-pTxhty8A8t8joT2SHnx8@z>

> diff --git a/pkgs/by-name/pi/pixelfed/package.nix b/pkgs/by-name/pi/pixelfed/package.nix
> @@ -39,6 +40,20 @@ phpPackage.buildComposerProject2 (finalAttrs: {
>      hash = "sha256-50SjsCPCNmErBfAe0dYl0bpaWoJ3v2qikABcpCgEkmQ=";
>    };
>  
> +  patches = [
> +    # https://github.com/NixOS/nixpkgs/issues/599352
> +    (fetchpatch2 {
> +      name = "matches-actor-url-concern.patch";

```suggestion
      name = "CVE-2026-144668_matches-actor-url-concern.patch";
```
