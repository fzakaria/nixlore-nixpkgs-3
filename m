From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildSupport: add helpers for verifying code signatures
Date: Sun, 12 May 2019 11:46:14 +0000
Message-ID: <43233.rc283133060@nixpkgs.nixlore.dev>
In-Reply-To: <43233.patch.27387270beba@nixpkgs.nixlore.dev>
References: <43233@nixpkgs.nixlore.dev> <43233.patch.27387270beba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43233#discussion_r283133060
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchpgpkey/default.nix b/pkgs/build-support/fetchpgpkey/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  fingerprint
> +, ... } @ args:
> +
> +lib.overrideDerivation (fetchurl ({
> +
> +  name = "pubkey-${fingerprint}";
> +
> +  postFetch =

I think we could reduce issues when a key gets an additional signature (eg. for when fetching from sks-keyservers) by stripping it of all UIDs, signatures, etc. before the `sha256` check.
