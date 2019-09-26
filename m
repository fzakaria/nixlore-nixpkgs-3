From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macvim: Add sandboxProfile
Date: Thu, 26 Sep 2019 22:14:07 +0000
Message-ID: <69576.rc328848689@nixpkgs.nixlore.dev>
In-Reply-To: <69576.rc328839187@nixpkgs.nixlore.dev>
References: <69576@nixpkgs.nixlore.dev> <69576.rc328839187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69576#discussion_r328848689
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/macvim.nix b/pkgs/applications/editors/vim/macvim.nix
> @@ -133,6 +133,9 @@ stdenv.mkDerivation {
>      find $out/share/man \( -name eVim.1 -or -name xxd.1 \) -delete
>    '';
>  
> +  # We rely on the user's Xcode install to build
> +  __noChroot = true;

It's similar to __noChroot since it allows defining arbitrary sandbox rules, but enables only opening only filesystem or a more limited subset of paths. This is the starting point that's used for the build sandbox.  https://github.com/NixOS/nix/blob/5038e1bec43a71c97ae7f8be07218a8a2edbb6a1/src/libstore/sandbox-defaults.sb

eg.

```
(allow file-read* process-exec (subpath "/usr/bin")
                               (subpath "/Applications")
                               (subpath "/Library/Developer"))
```

or

```
(allow file-read* process-exec (subpath "/"))
; block homebrew dependencies
(deny file-read* process-exec (subpath "/usr/local"))
```
