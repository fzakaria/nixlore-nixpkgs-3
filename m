From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: use overrideAttrs instead of overrideDerivation
Date: Sun, 30 Oct 2016 18:27:55 +0000
Message-ID: <20001.rc85665792@nixpkgs.nixlore.dev>
In-Reply-To: <20001.patch.3d99eea85208@nixpkgs.nixlore.dev>
References: <20001@nixpkgs.nixlore.dev> <20001.patch.3d99eea85208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20001#discussion_r85665792
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/debug-info.nix b/nixos/modules/config/debug-info.nix
> @@ -17,10 +17,9 @@ with lib;
>          where tools such as <command>gdb</command> can find them.
>          If you need debug symbols for a package that doesn't
>          provide them by default, you can enable them as follows:
> -
>          <programlisting>
>          nixpkgs.config.packageOverrides = pkgs: {
> -          hello = pkgs.lib.overrideDerivation pkgs.hello (attrs: {
> +          hello = pkgs.lib.overrideAttrs pkgs.hello (attrs: {

This should be:

```
    hello = pkgs.hello.overrideAttrs (oldAttrs: {
      separateDebugInfo = true;
    });
```
