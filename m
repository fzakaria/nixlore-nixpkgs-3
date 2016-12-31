From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gup: 0.5.5 -> 0.6.0 and extract src into JSON
Date: Sat, 31 Dec 2016 00:21:16 +0000
Message-ID: <21516.rc94265638@nixpkgs.nixlore.dev>
In-Reply-To: <21516.rc94261591@nixpkgs.nixlore.dev>
References: <21516@nixpkgs.nixlore.dev> <21516.rc94261591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21516#discussion_r94265638
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gup/.gitignore b/pkgs/development/tools/build-managers/gup/.gitignore
> @@ -0,0 +1 @@
> +src.json.gup

Not at this point - it's just:

```
#!bash -eu
update_script="$(which nix-prefetch-src)"
gup -u src.in.json "$update_script"
"$update_script" src.in.json "$1"
```

..which relies on [a script](https://github.com/timbertson/app-customisations/blob/master/bin/nix-prefetch-src) in https://github.com/timbertson/app-customisations/ being on `$PATH`. One day I might package it for easy public use, but I haven't put in that effort yet.
