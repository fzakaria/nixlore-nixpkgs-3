From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactoring nixpkgs using nixpkgs-fmt
Date: Fri, 03 Apr 2020 07:36:59 +0000
Message-ID: <84122.rc402790755@nixpkgs.nixlore.dev>
In-Reply-To: <84122@nixpkgs.nixlore.dev>
References: <84122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84122#discussion_r402790755
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -390,15 +386,15 @@ rec {
> [...]
>        recurse = index: startAt:
> -        let cutUntil = i: [(substring startAt (i - startAt) s)]; in
> -        if index <= lastSearch then
> -          if startWithSep index then
> -            let restartAt = index + sepLen; in
> -            cutUntil index ++ recurse restartAt restartAt
> +        let cutUntil = i: [ (substring startAt (i - startAt) s) ]; in
> +          if index <= lastSearch then

This shouldn't be indented
