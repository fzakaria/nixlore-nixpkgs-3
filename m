From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] roon-server: disable DynamicUser
Date: Wed, 07 Aug 2019 19:52:25 +0000
Message-ID: <66291.rc311733842@nixpkgs.nixlore.dev>
In-Reply-To: <66291.rc311726391@nixpkgs.nixlore.dev>
References: <66291@nixpkgs.nixlore.dev> <66291.rc311726391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66291#discussion_r311733842
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -340,6 +340,7 @@
>        cockroachdb = 313;
>        zoneminder = 314;
>        paperless = 315;
> +      roon-server = 316;

I can only think of some kind of service that needs to interact with other instances on different machines by means of moving files between them, and for some reason not having implemented uid adjustments. IIRC an old version of NFS might have been such a case.
