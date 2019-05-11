From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix Zathura on Darwin
Date: Sat, 11 May 2019 22:18:03 +0000
Message-ID: <61295.rc283113157@nixpkgs.nixlore.dev>
In-Reply-To: <61295.rc283110964@nixpkgs.nixlore.dev>
References: <61295@nixpkgs.nixlore.dev> <61295.rc283110964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61295#discussion_r283113157
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/zathura/default.nix b/pkgs/applications/misc/zathura/default.nix
> @@ -1,5 +1,5 @@
>  { config, pkgs
> -, useMupdf ? config.zathura.useMupdf or true
> +, useMupdf ? config.zathura.useMupdf or (!pkgs.stdenv.isDarwin)

Yeah might just be a bad link. Not required for merging, but if you could look at the output of:

```
$ otool -L /nix/store/27fc303khwdkqkbb3skr7dsrkdmlsld6-zathura-pdf-mupdf-0.3.4/lib/zathura/libpdf-mupdf.dylib
```

that would be helpful
