From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mumble: fix hang on reconfiguring audio
Date: Sun, 21 Oct 2018 14:30:52 +0000
Message-ID: <48774.rc226864999@nixpkgs.nixlore.dev>
In-Reply-To: <48774.patch.773c8807c99f@nixpkgs.nixlore.dev>
References: <48774@nixpkgs.nixlore.dev> <48774.patch.773c8807c99f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48774#discussion_r226864999
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
> @@ -118,12 +118,21 @@ let
> [...]
> -          + "ea861fe86743c8402bbad77d8d1dd9de8dce447e.patch";
> -      sha256 = "1r50dc8dcl6jmbj4abhnay9div7y56kpmajzqd7ql0pm853agwbh";
> -    });
> +    patches = [
> +      # Fix compile error against boost 1.66 (#33655):
> +      (fetchpatch {
> +        url = "https://github.com/mumble-voip/mumble/commit/"
> +            + "ea861fe86743c8402bbad77d8d1dd9de8dce447e.patch";

Just as an aside, I don't really see any use in splitting the url like that. It only makes copying it harder.
