From: "pinktrink" <pinktrink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.strings.intersperse` -> `lib.lists.intersperse`.
Date: Sat, 07 Dec 2019 10:56:17 +0000
Message-ID: <75102.rc355115394@nixpkgs.nixlore.dev>
In-Reply-To: <75102.patch.8527821b1a2e@nixpkgs.nixlore.dev>
References: <75102@nixpkgs.nixlore.dev> <75102.patch.8527821b1a2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75102#discussion_r355115394
X-GitHub-Login: pinktrink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -54,9 +54,10 @@ rec {
>      separator:
>      # Input list
>      list:
> -    if list == [] || length list == 1
> +    lib.warn "`lib.strings.intersperse' is deprecated and will be removed. Please use `lib.lists.intersperse'."

@d-goldin How is this?
