From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.strings.intersperse` -> `lib.lists.intersperse`.
Date: Fri, 06 Dec 2019 15:27:47 +0000
Message-ID: <75102.rc354887222@nixpkgs.nixlore.dev>
In-Reply-To: <75102.patch.8527821b1a2e@nixpkgs.nixlore.dev>
References: <75102@nixpkgs.nixlore.dev> <75102.patch.8527821b1a2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75102#discussion_r354887222
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -3,6 +3,7 @@
>  let
>  
>  inherit (builtins) length;
> +inherit (lib.lists) intersperse;

Are there parts of the nixpkgs code that depend on this directly? If so, it would be best to fix those up. As for external uses, I think it would be good to add a remark that this is deprecated or possibly even add a wrapper function that logs out a warning so that we can actually ditch this in some while.
