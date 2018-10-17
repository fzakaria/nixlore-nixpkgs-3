From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] group the release info
Date: Wed, 17 Oct 2018 08:39:20 +0000
Message-ID: <48588.rc225830029@nixpkgs.nixlore.dev>
In-Reply-To: <48588.patch.2a838cb6d742@nixpkgs.nixlore.dev>
References: <48588@nixpkgs.nixlore.dev> <48588.patch.2a838cb6d742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48588#discussion_r225830029
X-GitHub-Login: edolstra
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

Why not just put the release info here? I don't really see the point in putting it in a separate file (except for easy parseability, but that's already lost if you use a Nix expression instead of a plain file like .version).
