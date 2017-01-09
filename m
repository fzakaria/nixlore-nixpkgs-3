From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox, thunderbird: add updateScript
Date: Mon, 09 Jan 2017 14:22:44 +0000
Message-ID: <21405.rc95163181@nixpkgs.nixlore.dev>
In-Reply-To: <21405.patch.138407abd76e@nixpkgs.nixlore.dev>
References: <21405@nixpkgs.nixlore.dev> <21405.patch.138407abd76e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21405#discussion_r95163181
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/update.nix b/pkgs/applications/networking/browsers/firefox/update.nix
> @@ -0,0 +1,54 @@
> [...]
> +, baseUrl ? "http://archive.mozilla.org/pub/firefox/releases/"
> +, versionSuffix ? ""
> +}:
> +
> +let
> +  version = (builtins.parseDrvName name).version;
> +in writeScript "update-${name}" ''
> +  PATH=${coreutils}/bin:${gnused}/bin:${gnugrep}/bin:${xidel}/bin:${curl}/bin:${ed}/bin

This really should be abstracted over (stdenv-style). E.g.
```
  mkUpdateScript "update-${name}"
    [ xidel curl ]
    ''
      script...
    ''
```
where `mkUpdateScript` takes care of setting `PATH` and adding default dependencies like coreutils.
