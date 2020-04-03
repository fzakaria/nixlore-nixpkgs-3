From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactoring nixpkgs using nixpkgs-fmt
Date: Fri, 03 Apr 2020 07:35:35 +0000
Message-ID: <84122.rc402790031@nixpkgs.nixlore.dev>
In-Reply-To: <84122@nixpkgs.nixlore.dev>
References: <84122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84122#discussion_r402790031
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings-with-deps.nix b/lib/strings-with-deps.nix
> @@ -54,25 +54,27 @@ rec {
> [...]
>        f = done: todo:
> -        if todo == [] then {result = []; inherit done;}
> +        if todo == [ ] then { result = [ ]; inherit done; }
>          else
>            let entry = head todo; in
> -          if isAttrs entry then
> -            let x = f done entry.deps;
> +            if isAttrs entry then

This shouldn't be indented
