From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactoring nixpkgs using nixpkgs-fmt
Date: Fri, 03 Apr 2020 04:15:03 +0000
Message-ID: <84122.rc402727387@nixpkgs.nixlore.dev>
In-Reply-To: <84122@nixpkgs.nixlore.dev>
References: <84122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84122#discussion_r402727387
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -435,10 +437,11 @@ rec {
> [...]
> -      else if isAttrs pat then isAttrs val && matchAttrs pat val
> -      else pat == val
> -    ) [pattern attrs]));
> +        if length values == 1 then false
> +        else if isAttrs pat then isAttrs val && matchAttrs pat val
> +        else pat == val
> +    ) [ pattern attrs ]
> +    ));

This shouldn't be expanded.
