From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Allow_directories_with_a_default.nix_to_be_impo?= =?utf-8?q?rted_as_an_overlay._Cl=E2=80=A6?=
Date: Fri, 24 Feb 2017 10:12:36 +0000
Message-ID: <23102.rc102913330@nixpkgs.nixlore.dev>
In-Reply-To: <23102.rc102849116@nixpkgs.nixlore.dev>
References: <23102@nixpkgs.nixlore.dev> <23102.rc102849116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23102#discussion_r102913330
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/impure.nix b/pkgs/top-level/impure.nix
> @@ -45,7 +45,7 @@ in
>        overlays = dir:
>          let content = readDir dir; in
>          map (n: import (dir + ("/" + n)))
> -          (builtins.filter (n: builtins.match ".*\.nix" n != null)
> +          (builtins.filter (n: (builtins.match ".*\.nix" n != null) || pathExists (dir + ("/" + (n + "/default.nix"))))

As mentioned in my comment:

> I'm using parenthesis to force the type to string because that seems to be the preferred style in this module. Also can't use ${} because of the old string ‘/nix/store/xxx/’ cannot refer to other paths

`dir` is of type path and `+` has a different meaning for path. I could also use `toString`
