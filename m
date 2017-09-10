From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sddm: 0.14.0 -> 0.15.0
Date: Sun, 10 Sep 2017 09:43:43 +0000
Message-ID: <29129.rc137945056@nixpkgs.nixlore.dev>
In-Reply-To: <29129.rc137924733@nixpkgs.nixlore.dev>
References: <29129@nixpkgs.nixlore.dev> <29129.rc137924733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29129#discussion_r137945056
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/sddm/default.nix b/pkgs/applications/display-managers/sddm/default.nix
> @@ -20,13 +14,9 @@ in mkDerivation rec {
> [...]
>      repo = "sddm";
>      rev = "v${version}";
> -    sha256 = "0wwid23kw0725zpw67zchalg9mmharr7sn4yzhijq7wqpsczjfxj";
> +    sha256 = "1wissgl7wd7fblq8ghz8n2fr6wqip7h88p9fiarfpvi1918fgng8";
>    };
>  
> -  patches =
> -    copyPathsToStore (lib.readPathsFromFile ./. ./series)

I stand corrected:

* `patchFixUserAvatars` has indeed been accepted upstream
* `sddm-ignore-config-mtime.patch` is still needed

I have fixed it, tested it and rebased the PR to the current master.
