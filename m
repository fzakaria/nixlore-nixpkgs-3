From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] group the release info
Date: Thu, 15 Nov 2018 20:53:04 +0000
Message-ID: <48588.rc234003536@nixpkgs.nixlore.dev>
In-Reply-To: <48588.rc225715594@nixpkgs.nixlore.dev>
References: <48588@nixpkgs.nixlore.dev> <48588.rc225715594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48588#discussion_r234003536
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -92,11 +92,16 @@ rec {
> [...]
>    # The current full nixpkgs version number.
>    version = release + versionSuffix;
>  
>    # The current nixpkgs version number as string.
> -  release = lib.strings.fileContents ../.version;
> +  release = release-info.release;
> +
> +  # Note: the first letter is bumped on every release.  It's an animal.

fixed in 49a9011
