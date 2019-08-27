From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wev: init at 2019-08-11
Date: Tue, 27 Aug 2019 12:35:37 +0000
Message-ID: <67460.rc318054131@nixpkgs.nixlore.dev>
In-Reply-To: <67460.rc317414587@nixpkgs.nixlore.dev>
References: <67460@nixpkgs.nixlore.dev> <67460.rc317414587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67460#discussion_r318054131
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/wev/default.nix b/pkgs/tools/misc/wev/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +, wayland, wayland-protocols, libxkbcommon
> +}:
> +
> +let
> +  version = "2019-08-11";
> +  commit = "47d17393473be152cf601272faf5704fff1c3f92";
> +in stdenv.mkDerivation {
> +  pname = "wev-unstable";

@mmahut yeah, I guess it's controversial atm (there are arguments for and against each variant) and we don't have an official rule for it yet (afaik).

I did look into it a bit more and it seems like most packages actually do put it in the `version` attribute atm:
```
michael@jarvis> git rev-parse HEAD
79c6d22c1fc55b69961f5b72c3b293fc739d0ef6
michael@jarvis> git grep -E '(pname|version) = ".*unstable' | grep -oE "pname|version" | sort | uniq -c
     10 pname
    156 version
```

But some of the dedicated PRs ("treewide: name -> pname") also put it into `pname`.

With a quick search I found the following discussion regarding this: https://github.com/NixOS/nixpkgs/issues/61691#issuecomment-493774141
