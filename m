From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] entire: 0.13.6 -> 0.14.1
Date: Mon, 14 Dec 2026 18:57:10 +0000
Message-ID: <600904.rc4918504375@nixpkgs.nixlore.dev>
In-Reply-To: <600904.rc4896170563@nixpkgs.nixlore.dev>
References: <600904@nixpkgs.nixlore.dev> <600904.rc4896170563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600904#discussion_r4918504375
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214185710.hvrogtqH9oXjZal-D643--znH1rPJPTkaOzJCZfBPsU@z>

> diff --git a/pkgs/by-name/en/entire/package.nix b/pkgs/by-name/en/entire/package.nix
> @@ -2,27 +2,45 @@
> [...]
>    stdenv,
>    writableTmpDirAsHomeHook,
>    nix-update-script,
>  }:
>  
> -buildGo127Module (finalAttrs: {
> +let
> +  # Entire requires Go 1.27.5 or newer.

> I thought all changes should go through master to staging-next to staging

mass rebuilds go into `staging` directly, that is the case of #599489, which is a required change for this bump. and that will eventually be merge back into master.

---

but that pr is already on staging-next, so we may just wait a bit for it to get to master before merging this
https://nixpkgs-tracker.ocfox.me/?pr=599489
