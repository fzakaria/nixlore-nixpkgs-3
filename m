From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] group the release info
Date: Thu, 15 Nov 2018 20:52:28 +0000
Message-ID: <48588.rc234003359@nixpkgs.nixlore.dev>
In-Reply-To: <48588.rc225830029@nixpkgs.nixlore.dev>
References: <48588@nixpkgs.nixlore.dev> <48588.rc225830029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48588#discussion_r234003359
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -92,11 +92,16 @@ rec {
> [...]
>    version = release + versionSuffix;
>  
>    # The current nixpkgs version number as string.
> -  release = lib.strings.fileContents ../.version;
> +  release = release-info.release;
> +
> +  # The current nixpkgs version code name.
> +  codeName = release-info.codename;

fixed in 49a9011
