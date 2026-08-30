From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongoc_2: init at 2.6.1
Date: Sun, 30 Aug 2026 01:46:08 +0000
Message-ID: <411219.rc3888194193@nixpkgs.nixlore.dev>
In-Reply-To: <411219.patch.b3c4e5ac7482@nixpkgs.nixlore.dev>
References: <411219@nixpkgs.nixlore.dev> <411219.patch.b3c4e5ac7482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411219#discussion_r3888194193
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260830014608.eLZm4Tad5FWX-NxqeSre8WMx28VZsgIoUpLsQpLmejA@z>

> diff --git a/pkgs/by-name/mo/mongoc/package.nix b/pkgs/by-name/mo/mongoc/package.nix
> @@ -10,19 +10,25 @@
>    icu,
>    cyrus_sasl,
>    snappy,
> +  nix-update-script,
> +  version ? "1.30.8",
> +  hash ? "sha256-gdng/aVri59LkHTX+CZqSa9rQ/29EAai3DPXsWm+4HM=",

I would rather move this file to a generic.nix file and make both packages import from it, so that we do not rely here on the fallback values.
