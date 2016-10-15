From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] screengrab: init at 2016-02-24
Date: Sat, 15 Oct 2016 00:01:56 +0000
Message-ID: <19561.rc83519346@nixpkgs.nixlore.dev>
In-Reply-To: <19561.rc83518150@nixpkgs.nixlore.dev>
References: <19561@nixpkgs.nixlore.dev> <19561.rc83518150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19561#discussion_r83519346
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lxqt/optional/screengrab/default.nix b/pkgs/desktops/lxqt/optional/screengrab/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    xorg.libXdmcp    
> +  ];
> +
> +  patches = [
> +    # patches from debian
> +    ./disable-uploads.patch
> +    ./disable-cli-upload-option.patch
> +    ./core-cli-upload-option.patch

There are reports that it is broken. For instance https://github.com/QtDesktop/screengrab/issues/28. There is PR for that: https://github.com/QtDesktop/screengrab/pull/29.

It is also reported on Debian: https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=834517.

But I haven't tried uploading yet.

_Edit:_ uploading is not working for me either.
