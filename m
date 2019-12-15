From: "pinktrink" <pinktrink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.strings.intersperse` -> `lib.lists.intersperse`.
Date: Sun, 15 Dec 2019 08:35:45 +0000
Message-ID: <75102.rc357962267@nixpkgs.nixlore.dev>
In-Reply-To: <75102.rc355115394@nixpkgs.nixlore.dev>
References: <75102@nixpkgs.nixlore.dev> <75102.rc355115394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75102#discussion_r357962267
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

Oh, good call, that was a moment of stupidity. I'll fix that.
