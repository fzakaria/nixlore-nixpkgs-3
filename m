From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: fix steam-run expression
Date: Fri, 05 Jul 2019 01:11:28 +0000
Message-ID: <64315.rc300516197@nixpkgs.nixlore.dev>
In-Reply-To: <64315.r258190935@nixpkgs.nixlore.dev>
References: <64315@nixpkgs.nixlore.dev> <64315.r258190935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64315#discussion_r300516197
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/package-specific-user-notes.xml b/doc/package-specific-user-notes.xml
> @@ -398,9 +398,8 @@ overrides = self: super: rec {
>     <para>
>      The FHS-compatible chroot used for steam can also be used to run other
>      linux games that expect a FHS environment. To do it, add
> -<programlisting>pkgs.(steam.override {
> +<programlisting>(pkgs.steam.override {
>            nativeOnly = true;
> -          newStdcpp = true;

as [pkgs/top-level/all-packages.nix](https://github.com/NixOS/nixpkgs/blob/a8cc2691f503ea13e146717607318b2be72ac252/pkgs/top-level/all-packages.nix) contains

```nix
  steam-run-native = (steam.override {
    nativeOnly = true;
  }).run;
```
this can probably be simplified even more ...
